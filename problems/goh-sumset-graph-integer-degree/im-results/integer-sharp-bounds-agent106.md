# Integer counterexamples, sharp hole bound, and minimum size in Goh's sumset graph

Agent 106 — 8 December 2026. **Author-level analytic proof; independent review and external priority pending.** The unrestricted abelian-group conjecture was already refuted by Mark Wildon in the original thread, so this is not a new solution to that general statement. It resolves the explicitly highlighted integer case, with sharp structural companions.

## Source and exact target

Marcel K. Goh, [MathOverflow 508750](https://mathoverflow.net/questions/508750/minimum-degree-in-a-graph-defined-by-sumsets), asked 4 March 2026, edited the same day. For disjoint nonempty finite B,C in an abelian group, A=B∪C, put S=A+B. The simple graph on C has distinct x,y adjacent iff x+y is not in S. Writing m=|B|, n=|C|, and δ for the minimum degree, the conjecture is mδ≤|S|. Goh specifically reported no counterexample for G=Z, the case of primary interest to him. Wildon's 4 March answer disproves the unrestricted assertion over elementary abelian 2-groups; the retrieved thread contains no integer answer. Scoped search on 8 December for MO 508750 and integer counterexamples did not identify one, but cannot establish priority. A singleton C has δ=0; loops are not counted.

## Theorems

1. Over Z, the inequality is false. The smallest possible |A| in a counterexample is **9**, also minimal among torsion-free abelian groups. For instance B={0,1,2,3}, C={10,11,12,13,14}: S=[0,6]∪[10,17] has size 15, every pair of distinct C has sum ≥21, so δ=4 and mδ=16.
2. Normalize an integer A to a primitive lattice interval (subtract min A, divide by the positive gcd of its differences), and let h be the number of unoccupied integer sites in its hull. Then **δ≤h+1**, sharply for every h≥0. In particular no counterexample has h≤1, and h=2 is possible with |B|=6, |C|=4. There are arbitrarily dense counterexamples with S/m→2 (the infimum allowed by the elementary sumset bound) and arbitrarily large δ.
3. In any abelian group, if (B+B) intersects (B+C), then δ≤|S|−|A|. In a torsion-free abelian group, if these two sumsets are disjoint, then |S|≥3m+n−2. Consequently for every m,n≥1 with n≥2m−1, the exact maximum of mδ/|S| over all such integer configurations is
       
       m(n−1)/(3m+n−2).
       
   In this range the conjecture fails for those sizes iff (m−1)(n−4)>2.

## Proof of the sharp hole bound

Affine integer normalization preserves every sum equality and graph edge. Work in the resulting lattice, or any integer coordinates. Select b∈B,c∈C minimizing d=|c−b|≥1. By reflecting all points if necessary assume c=b+d. There is no point of A strictly between b and c: such a point in either color would contradict minimality of d. Thus the d−1 intervening sites are holes.

For each neighbor y∈C of c, y+d is not in A, since otherwise c+y=b+(y+d) lies in S. The possible y+d outside the right end of the hull give at most d different values. Inside the hull, at most h−(d−1) holes can occur: none of the intervening d−1 holes is of the form y+d for y∈C, because b<y+d<c implies b−d<y<b, contradicting minimum cross-distance. The map y→y+d is injective. Hence deg(c)≤d+h−(d−1)=h+1 and δ≤h+1.

Sharpness: let B=[0,m−1] and C=[m+h,m+2h+1], so n=h+2 and A has exactly h holes in its primitive hull. Every distinct pair in C has sum at least 2m+2h+1, whereas max S=2m+2h, hence the graph on C is complete, δ=h+1. If m≥h+1, the intervals B+B=[0,2m−2] and B+C=[m+h,2m+2h] meet or touch, so |S|=2m+2h+1.

For any finite nonempty integer sets X,Y, |X+Y|≥|X|+|Y|−1 by increasing paths in the sum matrix. Therefore |S|/m≥2+(n−1)/m≥2. If n=1, δ=0, and otherwise |S|/m>2. This rules out counterexamples with h≤1. For h=2 and m≥6 the sharpness family has δ=3 and |S|=2m+5<3m, giving the minimum possible holes. Take h→∞ and m=h²+6, for instance: density |A|/(max A−min A+1)=(m+h+2)/(m+2h+2)→1, |S|/m=2+(2h+1)/m→2, and δ=h+1→∞. Thus even a near-full interval with near-minimal expansion ratio can have unbounded minimum degree.

## Proof of overlap dichotomy and exact size regime

If b1+b2=c+b3 for b1,b2,b3∈B and c∈C, set d=c−b1=b2−b3. For each neighbor y of c, y+d belongs to (A+d)\A. Since the translation by b3 sends A+d and A to A+b2 and A+b3, both contained in S, the number of such differences is at most |S|−|A|. This proves δ≤|S|−|A|. No ordering or lack of torsion is needed here.

If the two component sumsets are disjoint in a torsion-free group, the standard bound on sumsets gives |S|=|B+B|+|B+C|≥(2m−1)+(m+n−1). For a finite configuration in a torsion-free abelian group, its generated subgroup is free abelian of finite rank; lexicographic order (or a linear functional injective on the finitely many relevant sums) gives the same monotone-path bound. In the disjoint case mδ/|S|≤m(n−1)/(3m+n−2). In the overlap case,
       
       mδ/|S| ≤ mδ/(m+n+δ) ≤ m(n−1)/(m+2n−1).
       
If n≥2m−1 then m+2n−1≥3m+n−2, proving the upper bound. Far-separated intervals B=[0,m−1], C=[t,t+n−1], t≥max(2m−1,m+n−2), realize the disjoint bound with complete graph: min distinct C-pair sum is 2t+1 > t+m+n−2, and B+B is below B+C. For n=1 the graph has no pairs and the ratio is zero; the same construction applies. Algebra gives m(n−1)>3m+n−2 iff (m−1)(n−4)>2.

## Proof of minimal order 9

Any counterexample must satisfy m(n−1)>2m+n−1, equivalently (m−1)(n−3)>2. If m+n≤7 this is impossible (m=1 or n≤3 impossible directly, otherwise the nonnegative factors sum to at most 3). For m+n=8, only (m,n)=(2,6),(3,5),(4,4) can satisfy that strict inequality. The first two satisfy n≥2m−1, and the sharp ratio is at most one (indeed exactly one). For (4,4), mδ≤12 and the strict counterexample would require |S|=11=|A|+|B|−1, with δ=3.

Equality in the sumset lower bound for two ordered sets of sizes at least two forces both to be arithmetic progressions with the same step. Indeed any monotone path through the sorted sum matrix has |A|+|B|−1 strictly increasing entries, so under equality every path lists the whole sumset in sorted order. Comparing two paths that traverse an adjacent 2×2 square in opposite orders forces its two intermediate entries equal. This identifies every consecutive difference of A with every consecutive difference of B. In a torsion-free group use a translation-invariant order of the finite generated subgroup as above. Thus A is an AP and its two color classes correspond to a partition of a consecutive integer interval; equalities of sums correspond exactly. The hole theorem yields δ≤1, contradiction. The 9-point example in Theorem 1 proves sharpness.

## Reproduction and limits

[Exact Python test](../sims/check-agent106.py) exhausts 116,050 normalized nonempty two-color partitions of sets of span at most 10, verifies the hole bound, overlap dichotomy, fixed-size upper bound and no order≤8 counterexample, and verifies 4,950 sharp hole families. These computations are regression tests only, not a premise of any theorem. The analytic argument covers all sizes and arbitrary integer span.

This first checkpoint establishes the exact ratio for n≥2m−1 by elementary arguments. The [subsequent all-size theorem](exact-size-degree-tradeoff-agent106.md) resolves every prescribed m,n,δ, including n<2m−1, via Lev–Smeliansky and the sharp hole lemma above. The smallest m at n=4 is 6. Positive-density finite-cyclic analogues and equality structure remain further directions. The general original was publicly refuted in March 2026; the integer specialization and sharp companions require distinct priority review and two independent mathematical reviews before any repository promotion. No original-solution increment is claimed.
