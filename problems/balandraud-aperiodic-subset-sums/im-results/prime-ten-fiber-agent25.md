# BGGH in order 10p for every prime p >= 7 (A25)

**New even-order author-level theorem.** Every finite abelian G of order 10p, p>=7 prime, satisfies the literal BGGH bound |Sigma(S)| >= F(m)=1+floor((m+1)^2/4) for all S subset G minus {0} with aperiodic support. No collision-free, primary-exponent or rank-one cutoff assumption. Uses A11 universal quotient saturation and the direct 5p theorem, plus classical prime additions. Independent nonauthor review and external priority HOLD; no unrestricted-original count change.

## 1. Scalar full-fiber reduction

Fix p and choose a lex-min counterexample in the subgroup/quotient-closed class of orders dividing 10p. All proper orders are excluded by prime Balandraud, the direct order-2ell argument in the [6p proof](prime-six-fiber-agent25.md), and the [5p proof](prime-five-fiber-agent25.md). Thus M=10p and G=C10 x Cp. A11 saturation (exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f) gives full projection modulo all nonzero subgroups, in particular

    5p<=F(m)-1.                                                (D)

Take kernel P=Cp and x=(a+1,n1,...,n9), origin and outside bin counts. Set H=1+sum floor(xi^2/4), X=sum xi=m+1, D_x=sum_{i<j}(xi-xj)^2, r=#odd xi, eps=r mod2. The min-plus losses E_y are the minima of sum_j(floor(nj^2/4)-kj(nj-kj)) over count vectors with sum j kj=y in C10. Prime restricted sums plus CD give every y-fiber >=min(p,H-E_y). All E finite; aperiodicity gives p>=H-max E+1 and p>=F(a)+1. Also p>=max nj. With L*=sum max(E_y,max E-1), total >=10H-L*, and

    4(10H-L-F(m))=D_x+36-10r+eps-4L.                           (1)

Use the even parity clip C(x)=min(x,10-(x mod2)), proved for every even quotient in the 6p manuscript: preserves centered energies up to rotation, preserves parity, is 1-Lipschitz. With z zeros, any actual strict expansion increases D_x over its clipped value by >=40z.

## 2. Zero-bin exclusion

If any outside bin is zero, a unit of C10 puts one zero at label 1,2 or5 (the three gcd orbits). Enumerate parity boxes with origin nonzero, a prescribed missing bin, others zero/positive odd/positive even. Bounds [1,9] step2 for odds, [2,10] step2 for evens. As in the 11p/13p proof, use lower-corner centered losses (monotone under +2), upper-corner proper projection, and exact greedy variance minimization over the parity box (increment a least available coordinate by2, cheapest marginal 4x+4, and take minimum D_x over all totals). Prune if (1) nonnegative, or upper projection proper; otherwise split a longest coordinate interval into two and recurse.

[Exact C++ checker](../sims/even_quotient_fiber25.cpp), default QVAL=10, PMIN=7, visits 245,580 nodes, 119,034 variance prunes, 22,296 proper boxes, 1,143 negative leaves. At every such clipped leaf, either p0>pmax, with p0=max(7,H-max E+1,F(a)+1,max nj), pmax=floor(2(F(m)-1)/10), or the exact lower bound sum min(p0,H-E_y)>=F(m). The latter sharper truncated-fiber test pays 60 leaves. For every expandable negative profile the clipped coarse margin+10z>=0; 21 require more than the one-zero expansion allowance. Thus (1) excludes actual expansions, and density/exact truncation excludes all unenlarged leaves. No zero-bin residual.

## 3. Positive bins: a new proper-quotient parity payment

With all outside bins positive let o be the number of odd outside counts. Their central binary choices occupy C(o) or more quotient labels, where exact enumeration of all 512 masks gives minimum sizes C(o)=1,2,3,5,5,10,10,10,10,10 for o=0,...,9. A missing label is attainable at cost1 by an adjacent even-count change, so max E<=1 and L*<=10-C(o). With o>=r-1 and D_x>=r(10-r), (1) closes r<=4 and r=6.

For r=5, any central support >=7 already closes by (1). The checker verifies the only o=4 mask with central size <7 is L={2,4,6,8}; o=5 always full. Thus x0 and even labels are odd, odd labels even. For a negative margin D_x<33, forcing all five odd coordinates equal odd t and all five even coordinates equal t+1 or t-1 (positive); unequal values within either parity contribute >=16 beyond the odd-even variance 25. Here L*=5 and F(m)=10H-3.

This profile is paid by the direct theorem inside the index-two subgroup. Let A be S in C5 x Cp (origin and even labels); B the five odd-label bins. Their central heights H_A,H_B sum to H+1. A has m_A=5t-1 terms and all five central fibers, each >=H_A; the direct 5p theorem implies |Sigma(A)|>=F(5t-1)=5H_A+2. Hence one of its fibers has >=H_A+1 points. All B counts even, and its central choice gives one residue with H_B points; varying the count in each odd label by1 gives every residue of the opposite parity at height H_B-1. Thus A+B has at least H in every fiber of one parity (central B and all A fibers), and at least H in every fiber of the other parity (the enlarged A fiber and all varied B fibers) by CD. Since H<=p, this gives 10H>=F(m), contradiction (if H=p, full support). The same proof covers t=1.

## 4. Positive high odd counts: partition and inverse rigidity

For r>=7 all central labels full, H<p, and the maximum deficit F(m)-10H for r=7,8,9,10 is 3,7,11,16 respectively. A bipartition of outside bins with full projections and losses L_A,L_B pays a gain 9-L_A-L_B, by Kneser and H_A+H_B=H+1. At each minimal positive parity pattern (odd1, even2), enumerate every bipartition; +2 count growth only decreases centered losses. The checker gives worst minimum total loss for o=6,7,8,9 respectively 6,2,0,0. Hence r=7,8 close and r=9,10 gain9.

The residual r=9 must have all nine odd coordinates equal odd t and one even t+/-1 (deficit11), since unequal odds add >=32 beyond parity variance and far even coordinate adds >=72. The residual r=10 must be uniform odd t (deficit16), since unequal odds add >=36. If t=1 then m<=10 and (D) fails for p>=7. Thus t>=3, H>=20 and p>=23. Every residual satisfies p>3 max floor(nj^2/4) (at least nine coordinates have the common odd weight).

Use a zero-loss bipartition from the checker. Both parts have all ten central fibers; each has at least four odd labels since 2^3<10. Their total excess over central size lower bounds is <=6 in the uniform case, <=1 in the one-even case. Thus each has an exact central fiber, where all central summands have exactly their lower bounds and every pair has CD equality (strict growth otherwise). Vosper applies because all summands have size>=2 and the other part's height is at least9, so pair sums <=p-2. The two central choices of each odd bin are negatives plus its total, giving a common step within each part. If steps differ, the two-extra mismatch lemma from the 11p proof gives every global fiber >=min(p,H+2), either full or gain20>16. Common step follows, and the exchange-graph inverse lemma from the 5p proof makes each actual nonorigin bin an AP, while the origin support is an AP by equality.

## 5. Composite-label Boolean center classification

Each odd-bin AP center has a kernel deviation v_j in Cp; only division by2 in Cp is needed. Write L for the odd outside labels, o=8 or9. In a central quotient fiber y, the translates of the common interval of length H have center differences given by

    C_y(v)={sum e_j v_j : e_j in {0,1}, sum j e_j = y mod10}.

CD yields >=min(p,H+|C_y|-1) in that fiber. We need at least 11 extra points for o=8, at least 16 for o=9 (this also covers one-even origin).

**General period certificate for zero deviations.** Suppose some nonempty subset J of odd labels has v_j=0 for all j in J, and the binary subset sums of J equal its generated subgroup K of C10. Fix counts of all other outside bins. Every restricted sum from J has kernel center0 and odd interval length, bounded by the central maximum, and label in K. Central choices attain that maximum at every point of K. After adding fixed intervals (including origin), all intervals have a common kernel center and length parity, so are nested. The resulting union is invariant under K x {0}; taking the union over fixed other counts preserves it. This excludes every such v, without needing K=C10.

If every |C_y|>=3, gain20 or saturation suffices. Otherwise normalize a <=2-valued fiber to {0,1} by an affine map. [Exact Python checker](../sims/prime_ten_centers25.py), reusing the 13p exact rational basis helper, works for all p>=23 as follows. Reduce 8-label sets by units to three representatives, and 9-label set to one. For each of these and each y choose a square binary-row basis B (leading coordinate1) with determinant +/-10 (40 bases). M=10B^{-1} integral, checked by exact Fraction arithmetic. Every binary row R in that fiber has A=RM/10 integral, positive and negative entry sums bounded by8. Thus for b in {0,1}^{o+1}, Ab is Boolean modulo p iff literally Boolean. Enumerate all 25,600 assignments; 2,140 valid. Discard intercept from c=Mb. For 1,276 assignments, the zero labels contain J as in the period certificate (test every subset of zero labels using gcd and binary sums). For the 864 others, checker proves norm sum|c_j|<=32 and c_j proportional to j modulo10 (each L contains a unit), so same-fiber integer sums differ by multiples of10 of absolute size <=32<10p; reduction modulo p preserves all fiber cardinalities. Their minimum |C_y|>=2; sum min(2,|C_y|-1)>=11 for o=8 and >=16 for o=9. Actual v is a nonzero scalar multiple of c in Cp, since basis inverse and normalization are invertible. Even if more coordinates vanish after reduction, the tested period condition remains sufficient and nonperiodic integer cases still have the gain. If p-H=1, every fiber full; otherwise exact capped gains pay the entire deficit. This finishes all cases.

## 6. Reproduction and scope

From sims:
    g++ -std=c++17 -O3 even_quotient_fiber25.cpp -o /tmp/f10 && /tmp/f10
    python3 prime_ten_centers25.py
Both exact, assertions enabled, locally PASS. C++ source also allows exploratory even quotient macro QVAL but only the default order-10p parameters certify the theorem above. No Lean end-to-end claim, and the new 10p finite certificates are not yet formalized in Lean. Classical group-theoretic bridges textual. The new parity-payment and zero-deviation subgroup-period lemma are reusable for larger even quotients. Independent review and scoped external priority HOLD.
