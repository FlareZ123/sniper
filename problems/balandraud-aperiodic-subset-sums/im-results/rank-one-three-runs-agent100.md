# Three-run closure of the symmetric unique-involution minimum-counterexample branch

Agent 100, 2026-12-12. **Conditional analytic branch closure, independent review and scoped external priority HOLD.** No new original-problem count. In a subgroup/quotient-closed class, let S be a lexicographic minimum counterexample to BGGH (first cardinality, then generated ambient order). If S=-S, the ambient group has exactly one nonzero involution, and S is collision-free modulo its involution subgroup, this branch is impossible. In particular there is no remaining finite-cardinality search in the symmetric collision-free binary-rank-one branch, assuming the pinned A17 reductions. This does not claim that every symmetric set satisfies BGGH independently of minimality, and does not eliminate asymmetric or higher-binary-rank cases.

## 1. Inputs and stronger 2-atom theorem

Use A17's [one-parity-loss reduction](rank-one-five-runs-agent17.md), exact blob 2f1f2bad7a95d5282384b2909097a1f871c7845a, Sections 1–3, itself conditional on A11 [saturation/origin cap](quotient-saturation-agent11.md), 9e77a82b2e20162a8d6cf0b4067581b14930469f, and A17's [involution-free triangle](involution-free-triangle-agent17.md), 8507b410cc3b824d28487df75cc4012e5f931b03, and [all-subhalf kernel exclusion](symmetric-minimum-kernel-agent17.md), b9f0acdf2210606edf563a727d9a1bde7bcd9bd8. In particular the odd-order two-/four-copy lift exclusions are inherited, not reproved here. We do not need A116's m>=600 short signed-relation theorem or A17's long-run cutoff.

The smallest weak half W of a putative counterexample has s=|W|>=14, B=Sigma(W), |B|=T(s)=s(s+1)/2, L=<W> even, n=|L|>=s(s+1), unique nonzero involution t, and A={0} union W union (-W). Then |A|=2s+1, |2A|=2|A|+1, A is collision-free modulo {0,t}, and

    |A+H|-|H| > |A|+1                         (K)

for every nontrivial H<=L with A+H proper. Also, no coset of a cyclic direction subgroup H=<d> can be full in A: for even h=|H| this follows from t-collision-freeness; for odd h a full origin coset yields a nonzero period of Sigma(S), and a full nonorigin coset is excluded by the two-copy lift proof of A17's all-subhalf kernel manuscript (a full bin qualifies for that extraction independently of the deficiency of the other bins). If H=L use A proper. These are precisely the conclusions needed below.

The new step is to use Hamidoune–Serra–Zemor, *On the critical pair theory in abelian groups: Beyond Chowla's Theorem*, Combinatorica 28 (2008), 441–467, [arXiv:math/0603478v2](https://arxiv.org/abs/math/0603478), Theorem 21 (arXiv numbering), DOI 10.1007/s00493-008-2262-8. For a generating 2-separable set E containing 0 with |E|>=3, put mu=kappa_2(E)-|E|. If mu<=4 and |E|<|L|-binom(mu+4,2), every 2-atom containing 0 has size two or is a subgroup. Here A itself witnesses 2-separability since n-|2A|>=2. Its Vosper property from A17 gives 0<=mu<=1, and n>=s(s+1) implies |A|<n-10. A subgroup atom would contradict (K). Thus a 2-atom is {0,d} for some d!=0 and

    |A union (A+d)|-|A| = kappa_2(A)+2-|A| <= 3.

Since no cyclic <d>-coset is full, this boundary is exactly the number of maximal runs in A in the direction d. It suffices to exclude at most three runs, for all h=ord(d) and all quotients, not merely cyclic ambient groups.

## 2. Quarter-arc exclusion, including nonunit multipliers

We use the rectification argument of A17, Section 4, in the following general form. If a character psi:L -> R/Z places A strictly in the centered quarter arc (-1/4,1/4) and has >=6 distinct values on A, the configuration is impossible. Indeed let Q be the order of its cyclic image, write psi(g) as a residue modulo Q, and lift each a to (z(a),a) in the group {(z,g) in Z x L : z mod Q=psi(g)}, where z(a) is its unique representative with |z(a)|<Q/4. This group is isomorphic to Z plus the finite kernel. Sums of lifts with the same L coordinate have congruent integer coordinates in (-Q/2,Q/2), hence equal. Thus the lifted A has doubling exactly 2|A|+1. Lev, *Small doubling in groups with moderate torsion*, SIAM J. Discrete Math. 36 (2022), 315–335, [arXiv:2008.09380](https://arxiv.org/abs/2008.09380), Theorem 2, applies: the doubling ratio 2+1/(2s+1) is <3(1-1/n0) for n0>=6 distinct integer projections. It supplies an AP P of length >=3 and a subgroup K of the finite factor with Atilde contained in P+K and (|P|-1)|K|<=|A|+1.

On projecting to L, K maps injectively to K'. If K' is nontrivial then |A+K'|-|K'|<=(|P|-1)|K'|<=|A|+1 and |A+K'|<=(3/2)(|A|+1)<n, contradicting (K). If K is trivial, A lies in a cyclic AP of length <=|A|+2, and its step generates L because 0 is in A and A generates. The actual extreme interval has length <n/2 and is unique as the complement contains the unique largest circular gap. Its reflection equals itself and its midpoint is 0, not the antipodal point (it contains 0 and is short). Up to independent signs, W consists of s distinct positive weights <=s+1. Their total is <=T(s+1)<n, so no modular wrap reduces the integer subset-sum count. Adding the jth increasing positive weight gives at least j new sums: the total of the first j weights and that total minus each one of the first j-1 weights are all strictly above the previous total. Hence |B|>=T(s)+1, contradiction. Sign changes only translate B. No injectivity of psi on L, or of multiplication by the chosen multiplier, is required.

## 3. Run classification and the invariant-only cases

Let H=<d>, h=|H|. Since each run is a proper interval in a cyclic coset, negation permutes maximal runs and reverses invariant runs. An odd invariant run has its center in A fixed by negation. The only possible such vertex is 0 (t is absent), so the central run C is the unique odd invariant run, of length a=2r+1. An even invariant run has a central edge {x,x+d} exchanged by negation, hence 2x=-d. There are at most two solutions x, differing by t. Two distinct such invariant runs would contain both x and x+t, violating collision-freeness. Thus there is at most one even invariant run. (For h=2 proper runs are singletons and the statement is immediate.)

With <=3 runs, either every run is invariant, or there are exactly C,D,-D for a reflected pair of length b>=1. In the first case if only C occurs, generation gives L=H, and the weights 1,...,s immediately give T(s)+1. Otherwise C and an even invariant run occur. If they lie in H, generation again gives L=H even and the second reflection center would be t, impossible. If the second is in a distinct coset, its image has order two, so generation gives [L:H]=2. A finite abelian L with one nonzero involution and a cyclic subgroup of index two is cyclic (the odd-primary component lies in H, the 2-primary component is cyclic). Use generator g with d=2g, possible by choosing an odd lift of the unit defining d modulo h. In g-coordinates the central run consists of even residues centered at zero, and the outside even-length run consists of odd residues centered at 0 or h modulo 2h. If h is odd, the latter center must be even, so is 0. If h is even and the center is h, the automorphism multiplying by h+1 fixes even residues and adds h to odd residues, moving its center to zero. Now A lies at distance <=2s in these coordinates, strictly less than n/4 since n>=s(s+1), s>=14. The generator character (composed with the automorphism if used) is injective and the quarter-arc exclusion applies.

## 4. Three runs: the quotient order is at most three

Now A=C union D union (-D), disjoint runs, |C|=a=2r+1, |D|=b=2 beta+1 (beta=(b-1)/2 may be half-integral), s=r+b. We use formal centers in cyclic coordinates; these are the real midpoints of the consecutive lifts, taken modulo h (or modulo n in generator coordinates). Write D=p+[0,b-1]d and x=p+beta*d for its formal center. Expressions like 3x in H-coordinates mean the integer displacement of 3p in H plus 3 beta, so no division of a group element is being assumed. The image of p generates L/H, cyclic of order q=[L:H]. The five interval contributions to 2A have quotient labels 0, +/-1, +/-2, respective formal centers 0,+/-x,+/-2x, and lengths, capped at h,

    J0=min(h,2 max(a,b)-1),
    J1=min(h,a+b-1), J2=min(h,2b-1).

The origin contribution includes both C+C and D-D, which are nested centered intervals (or the full coset). The other contributions are C+/-D and +/-2D.

If q>=4, H is nontrivial unless all runs are singletons (impossible since |A|>=29); (K) gives 2h>2s+2, so h>=s+2. The quotient labels 0,+1,-1,+2 are distinct; hence |2A|>=J0+2J1+J2. This exceeds 2a+4b+1=2|A|+1 by the following uniform integer inequality. Put d1=max(0,a+b-1-h), d2=max(0,2b-1-h). We must show J0>2d1+d2+4. If d1>0, 2d1<=a-5; if d2>0, 2d2<=2b-a-5. If both positive the right side is <=s-3, whereas J0>=min(s+2,2(2s+1)/3-1)>s-3. If only d1>0 the right side is <=a-1<J0 since a<h. If only d2>0, the right side is <=b+1 and b>=4, whereas both h and 2 max(a,b)-1 are >=b+2. If neither, J0>4 from a+2b=2s+1>=29. This is also the first unbounded Lean lemma.

## 5. Index three: overlap forces rectification

Here h=n/3>=5s. No contribution wraps onto its full coset; their lengths and the sum of the two relevant outside lengths are <h. The origin interval has length 2max(a,b)-1. In each nonzero coset the union of intervals of lengths L1=a+b-1 and L2=2b-1 has size U, the same by symmetry. Equality of |2A| gives

    U=a+2b-max(a,b)+1.

From U>=max(L1,L2) we get |a-b|<=2; moreover U<L1+L2 because b+max(a,b)>3. Thus the intervals overlap, and, lifting their union along H (length <h), their center difference has least absolute displacement at most U-(L1+L2)/2=2-|a-b|/2<=2. In the +1 coset the centers are x and -2x; hence this displacement is 3x in H-coordinates. This computation permits half-integer centers.

Extend the character chi(d)=1/h on H to L (extend cyclic generators successively, taking the necessary roots in R/Z). Then psi=3 chi puts the two reflected run centers within 2/h of zero, their radii at most 3 beta/h<=s/h, and the central radius 3r/h<=(s+1)/h, by |a-b|<=2. All images lie strictly in the quarter arc since s+2<h/4 for h>=5s, s>=14. A longest run has at least ceil((2s+1)/3)>=10 points; the order of psi(d) is >=h/3>=5s/3>6, giving at least six distinct character values. Apply Section 2.

## 6. Index two: collision-free removes the antipodal lift

Again L is cyclic; use g-coordinates with d=2g. Now h=n/2>=7.5s, the center of D is an integer x0 (its odd starting residue plus b-1), and v is the least absolute displacement of x0 modulo h, equivalently of 2x in H-coordinates. In the outside coset the two intervals I+ and I- of length a+b-1 centered at +/-x have relative center distance v in units of d. In H the central interval J0 has length 2max(a,b)-1 and the other intervals J+,J- of length 2b-1 have centers +/-2x. All individual intervals are shorter than h.

Suppose I+,I- are disjoint. The origin union must then have size 2b+3. This implies a<=b+2 and b>=3 from s>=14. J+ cannot be disjoint from J0, since their sizes would sum to at least 4b-2>2b+3; by symmetry J- also intersects J0. This forces v<=max(a-1,b-1)+b-1<=2s. Align the intervals in H-coordinates with centers 0,+/-v; their radii are <=2s (J0) and b-1 (J+/-). All lie within [-3s,3s], whose width <h. They overlap J0, so their union contains the entire integer interval from -v-(b-1) to v+(b-1), of length 2v+2b-1. Thus v<=2. But a+b-2=2r+b-1>=s-1>=13, so the outside intervals actually overlap, contradiction.

Consequently I+ and I- intersect, giving v<=a+b-2. Choose a representative delta of x0 modulo h with |delta|=v. In g-coordinates the pair center x0 modulo 2h equals delta or delta+h. If h is even, the same automorphism g->(h+1)g fixes H and moves the latter odd-residue run by h, so centers can be taken as +/-delta. If h is odd and x0=delta+h, translating D by t=h gives an even-residue interval with center delta and radius b-1. It must intersect C, since |delta|<=2r+b-1 and the endpoints are on the same even grid. This contradicts collision-freeness. Thus after the permitted automorphism, all A lie within coordinate radius max(2r,v+b-1)<=2s-2<n/4. The generator character gives the quarter-arc contradiction.

## 7. Index one: an overlap between five intervals is enough

Now n=h, L cyclic, take d-coordinates. The five intervals have lengths 2max(a,b)-1, two of a+b-1, two of 2b-1. Each is shorter than n; their raw sum 2max(a,b)+2a+6b-5 is >2a+4b+1, so at least two overlap. Their centers have indices i=-2,-1,0,1,2 times x. The corresponding radii are 2 beta, r+beta, max(2r,2 beta), r+beta, 2 beta. For an overlapping pair let k be the positive difference of their indices, 1<=k<=4. The least absolute displacement of kx modulo n is bounded by the sum of the two radii. For k=1,2,3,4 these upper bounds are respectively

    max(3r+beta,r+3beta),
    max(2r+2beta,4beta),
    r+3beta,
    4beta.

The character psi(d)=k/n puts every point of the reflected pair within these respective bounds plus k beta, divided by n, and central points within kr/n. In all four cases the numerator is <=4s-4 (use s=r+2 beta+1), and n>=s(s+1)>16s-16 for s>=14. Thus the images lie in the open quarter arc. The order of psi(d) is >=n/4>4s-4>=2s+1, so the longest run provides >=10 distinct values. Section 2 contradicts this final case.

## 8. Scope and reproducibility

This exhausts the at-most-three-run possibilities from the stronger published atom theorem. It uses no finite parameter search and improves the previous bound m<56100 to branch exclusion. The proof depends explicitly on A17's small-doubling and all-kernel reductions (and their A11 and published inputs); independent review and scoped priority remain HOLD. Combining with A112's all-order paired minimum-counterexample exclusion would exclude every symmetric minimum counterexample with unique involution, but the paired theorem is a separate conditional author-level result. Higher binary rank and asymmetry remain unresolved; the unrestricted conjecture is not claimed.

[RankOneThreeRuns100.lean](../sims/RankOneThreeRuns100.lean): seven unbounded scalar statements, local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true PASS, only propext, Classical.choice, Quot.sound. These check the numerical inequalities, not the group-theoretic or published structure theorems. Literature priority not asserted. The genuinely new argument is the stronger atom reduction and all-index three-run exclusion, not another run-count cutoff.
