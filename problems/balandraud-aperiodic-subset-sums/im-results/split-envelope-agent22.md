# Uniform simultaneous outside-count splitting and automatic signed envelopes

Agent 22, #4845, 2026-12-13. Author-level replacement of the split and signed-envelope gates in A94/A6's odd-order proof. This uses the new [strong triangle](higher-lift-strong-agent22.md) and [paired overlap](paired-overlap-agent22.md) estimates, with a further weakening of the latter. It eliminates the old dynamic target construction, separate large/mixed/nonmixed split theorems, and all signed-envelope targets. The structural gates are still required.

## 1. Minimum-counterexample setting and required splits

Assume a lexicographic minimum odd counterexample of order M>=57, m terms, k=floor(sqrt(M)), F(v)=1+floor((v+1)^2/4). Use A11 saturation/density and the established signed E3, sharp prime-bin, adaptive-five and directional-dedup interfaces. Thus m>=10, m<=2k+1, F(m-1)<M<=2F(m)-2; for every proper nonzero H of order h/index q, origin occupancy a satisfies F(a)<h and qF(a)<=F(m)-1.

The following antisymmetric partitions suffice for all the strong/weak triangle, critical pair and endpoint proofs:
* m<=2k-2: balanced halves, with only each half itself required for the strong triangles.
* m=2k-1 or 2k: balanced halves, and when m=2k and S is nonsymmetric, skew sizes k-1,k+1. For the strong triangles and deletion bounds, all descendants of size at least floor(m/2)-1 are sufficient. Critical overlap uses descendants of size k-1.
* m=2k+1: balanced halves, same descendant minimum floor(m/2)-1=k-1; no critical overlap needed.
* Endpoint I, m=2k-1,M=k^2+1, k even, at least three unpaired elements: additional skew k-2,k+1, descendant minimum k-2 (the larger half actually needs only k-1).

For each half size w let D=w-smin, where smin is its indicated minimum (D=0 for ordinary m<=2k-2). Require at least 2+D outside each index-three or index-five subgroup. For critical overlap also require at least three outside each index-seven subgroup in the **full half** (not every descendant). These requirements imply all generation and triangle hypotheses and, as shown next, the weakened paired-overlap hypotheses.

## 2. Further weakening the paired-overlap theorem

In [the paired overlap proof](paired-overlap-agent22.md), retain its individual lifted estimate for q>=9, using any k-1 descendant. For q=3,5,7, use the *full half* instead. Fullness at q=3 follows from two outside terms and prime CD. At q=5 or7, two or three outside terms, respectively, give z>=(q+1)/2 by aperiodic growth (or full projection). If either projection modulo H0 is full, the other has at least two points by generation. Otherwise lift the actual periods separately, P1,P2. Each lifted lower bound is at least (M/h0+h_i/h0)/2 where h0=|H0| and h_i=|P_i|. If either multiplier h_i/h0>=3, the pair pays M/h0+2. Otherwise both P_i=H0 and q_i=q. For q>=9 the previous proof pays, including its sole M63 exception via the larger half. For q=5,7, the total outside count of the two full halves equals that of S and is at least q: indeed a+1<(m+1)/sqrt(q) and m>=13 imply outside count > (m+1)(1-1/sqrt(q)) >7. Since both projections are aperiodic, their sizes sum to at least that outside count plus two. This proves overlap with only the split requirements in §1. No extra five/seven reserve for descendants is needed.

## 3. Automatic generation and signed-envelope gap

For every relevant descendant of size >=floor(m/2)-1, generation in index-three/five directions follows from its outside count. If a maximal subgroup has prime index p>=7, put r=floor(m/2)>=5. The origin occupancy bound gives p(a+1)^2<(m+1)^2<7r^2, so a<r-1. Thus no relevant descendant can lie in it.

For a generating antisymmetric W of size s used in the weak or endpoint-envelope proof, s>=7 and s in {k-1,k,k+1}, m in {2k-1,2k,2k+1}. Let A={0} union W union (-W). For any proper nonzero P of order h, its signed-envelope nonorigin coset count is 2j with j>=1. Let a=|W intersect P|. The sharp signed opposite-bin capacity is L=min_{l prime|h} L_l, with L_3=h/3+1, L_l=(h/l)floor(sqrt(4l-5)) for l>=5; adaptive L=2 at h5,a2, and L=1 at h3,a1. Hence s-a<=jL. If the desired strict gap fails, jh<=s+1, implying
    a+1>=j(h-L).
For h>=5, L<=3h/5 (direct l=5,7, quadratic for l>=11; l=3 uses h>=9). Since (a+1)^2<4h, the inequality forces h<25. At h3 the same inequality plus the exact cap handles all s>=6. The bounded check enumerates only h odd 3..23, a with 2a+1<=h,F(a)<h and prime T(a)+1<h, j<=floor((a+1)/(h-L)), and 6<=s<=a+jL. It finds exactly two possible failures: (h,a,j,s)=(7,2,1,6),(9,4,1,8).

The first has s<7, impossible in an envelope under consideration. For the second, k in {7,8,9}, m in {2k-1,2k,2k+1}, M<(k+1)^2. The E3 rank inequality (m^2-M)|G[3]|<=M(m-1) implies |G[3]|<9 since 9m^2>((k+1)^2-1)(m+8) in these nine cases. Thus P of order9 is cyclic; the four origin terms represent all signed pairs, so their subset sums fill C9 (positive representatives 1,2,3,4). Hereditary aperiodicity excludes this. Consequently
    |A+P|-|P|=2jh>2s+2=|A|+1
for every relevant envelope, with no separate split target. This is the strict condition needed by Hamidoune-Plagne and the subgroup-atom exclusion.

## 4. Exact hypergeometric split for 10<=m<=46

Let w1<=w2 be the requested half sizes. Separate each of the P opposite pairs (P<=w1; this is exactly the feasibility condition for the prescribed skew). Among the n=m-2P singletons, choose r=w1-P uniformly for the first color. No reserved-singleton loss occurs in this model.

For each prime p in {3,5,7}, let R_p=|G[p]|. There are exactly (R_p-1)/(p-1) subgroups of index p. For fixed m and split configuration, the admissible M interval is the density interval intersected with [57,infinity), and with the required square interval if k is fixed. For ordinary m<=2k-2 the lower bound is ceil((m+2)/2)^2. For endpoint-I skew use the exact M=k^2+1. Enumerate the powers R_p within the upper bound. Let Mmax be the largest odd multiple of R3 R5 R7 in the interval satisfying (p divides M iff R_p>1) and the E3 rank inequality. Skip empty profiles. R3<=m+3 follows as in A50's rank proof. The actual origin cap of any index-p subgroup is at most
    A_p=floor(sqrt(4 min(floor((F(m)-1)/p), Mmax/p-1)-1))-1
(with 0 if the inner bound is zero; integer floor on Mmax/p). This follows from the saturation and strict origin bound. Therefore O_p=m-A_p is a simultaneous lower bound on outside count. Drop any color's target already automatic from w_i-A_p.

For an index-p subgroup, suppose j of the P opposite pairs lie outside it. At least b=max(0,O_p-2j) of the n singletons are outside. Mark b of these; the number of marked terms in the first color has hypergeometric law. The probability it fails outside target t1 is at most
    sum_{0<=x<=min(b,r,t1-j-1)} binom(b,x) binom(n-b,r-x) / binom(n,r).
If j>=t1 the numerator is zero. For the second color replace r by n-r and t1 by t2; the denominator is unchanged. For each color separately maximize the numerator over j with 0<=j<=P,b<=n. Sum these two maxima, multiply by (R_p-1)/(p-1), and add for the three primes. This is a union-bound numerator for that P. If it is strictly less than binom(n,r) for all 0<=P<=w1, the desired split exists.

When exactly one subgroup has a nonautomatic target, one can instead use the deterministic support interval. For every feasible P,j, assign x marked singletons to first color where
    max(0,r-(n-b),t1-j)<=x<=min(b,r,b+j-t2).
If the interval is nonempty, both targets can be met. This uses no independence assumption between subgroups.

The exact [Lean certificate](../sims/SplitEnvelope22.lean) enumerates these rank profiles, checks the deterministic fallback or integer union-bound inequality, and verifies all 37 cardinality batches 10..46. Independent exact Python rational evaluation requires only 270 nondeterministic/nonautomatic rank profiles (zero failures; other rows automatic or use the one-subgroup interval). No enumeration of sets, random simulation, or order-wide split target optimization occurs.

## 5. Uniform probabilistic tail m>=47

Use the simpler independent-pair model of A50: separate true opposite pairs, reserve d=w2-w1 singleton terms to the larger color, pair remaining singletons, and orient each pair independently. Except for endpoint-I extra skew, d<=2 and all index-three/five targets are at most four, index-seven at most three. For each p let x=m+1, use n3=floor(2x/5)-1, n5=floor(11x/20)-1, n7=floor(3x/5)-1 marked unreserved outside terms. These are valid lower bounds since a+1<x/sqrt(p) and d<=2. If j pairs contain two marked terms then each color receives j+Bin(n_p-2j,1/2). The failure probability at threshold t (one less than target) is at most P_n(t)=2^(-n) sum_{i=0}^t binom(n,i): convolution gives P_n(t)>=P_{n-2}(t-1) when n>=2(t+1). Here this condition holds throughout.

Use R3<=m+3, R5,R7<=M<=x^2/2 (no assumption 3 divides M). The union bound is at most
    (m+2) P_n3(3) + ((x^2-2)/4) P_n5(3) + ((x^2-2)/6) P_n7(2).
All five bases m47..51 are strictly below one (exact cleared denominators). Increasing m by five increases each n_p by at least two. Every coefficient grows by <=5/4; for the quadratic coefficients this follows from m^2-38m-141>0 for m>=47. Since n>=3t-1, the adjacent-tail ratio P_{n+1}(t)/P_n(t)<=3/4 (by adjacent binomial coefficient ratios). Thus each summand decreases by at least factor 45/64 over the five-step progression. This proves the unbounded tail.

For the additional endpoint-I skew d=3, all prime divisors of M=k^2+1 are 1 mod4, so only index five requires attention. Its target <=5 and n=floor(11x/20)-2. Union bound <=((x^2-2)/4) P_n(4); the same five bases and five-step ratio argument work (indeed m47 alone has bound <0.445). This closes the special skew without a new cutoff.

## 6. Verification and consequences

The Lean file contains 37 finite split declarations, two finite envelope/rank declarations, five-base tail certificate, and three unbounded scalar lemmas. Every individual split batch was run with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, retaining the shared definitions and the single split theorem; all 37 exited 0 and are axiom-free. The six remaining declarations passed strictly in a separate run (finite ones axiom-free; algebraic ones standard axioms only). Monolithic large-batch reduction exceeded a tool timeout, so replay by retaining the common definitions preceding the first split theorem and one theorem plus its print-axioms command, then separately the tail definitions/lemmas. The independent Python rational calculation and full Lean #eval also pass. No native_decide, sorryAx or nonexact probability is used.

Thus the strong triangles, paired quotient overlap, all weak triangles and all three-run endpoint reductions now have common order-independent replacements using only the inherited structural interfaces. No dynamic strong-profile or envelope target construction is needed. The split is genuinely weaker than the old robust fullness requirements. The small M<57 bases, common structural cap/extraction gates and independent mathematical review/priority remain separate. No original-problem-count change.
