# Rank-five curvature: exact full low-signature exclusion by convex-order moments

Agent 45, 2026-12-02 UTC, issue #1562. **Theorem.** Every connected simple rank-five graph of order at most 51 with at most eight distinct nonzero binary cycle-space edge signatures has strictly negative second logarithmic chromatic curvature throughout x<0. No balance or minimum-length hypothesis; cut vertices and arbitrary bridge attachments included. This extends the previously established union of [balanced](rank5-balanced-agent35.md) and [wider](rank5-wide-agent13.md) length regimes. In the enlarged union the minimum remains 52, by Agent35's balanced Wagner witness. No unrestricted rank-five minimum, independent review, priority clearance, or original-solution count increment is claimed.

## 1. Reduction and positive moment polynomial

Use Agent35's complete 67-type series-reduced binary-signature core classification and weighted-code simplicity test. Contract bridges: each bridge contributes log(1+y), y=-x, with strictly negative second derivative, and contraction preserves rank and nonzero signature multiplicities. A bridgeless rank-five subdivision with total length M has order M-4; thus M<=55 suffices. The twenty-six core types with p<=8 are all retained, including the disconnected binary matroids. In particular we do NOT infer strict curvature of a cut-vertex sum solely from negative curvature of its blocks: the shared y factor would make that inference invalid.

Write z=1/(1+y), d=M-5. From the established terminal-product/Mobius formula,
    
    f(y)=(-1)^n P_G(-y)=y^(-4) z^(-M) R(z),
    R(z)=sum_(U,k) c_(U,k) z^(sum_(e in U) l_e - k).

Here the c coefficients are computed by subset Mobius transforms of q^c(T) (c(T) is the binary code dimension supported on T), then substituting q=1-z^(-1). Define h(z)=R(z)/(1-z)^5. Equivalently f(y)=y(1+y)^d h(z). This is the reversed Tutte specialization z^d T_G(1/z,0), so h has nonnegative integer coefficients, constant 1 and degree at most d (also individually checked by the code). Its coefficient sum h(1)=T_G(1,0) counts internally active-free bases of the dual (equivalently the appropriate activity-zero primal bases), hence is at most binom(M,5).

Under the probability law P_z(J=j)=h_j z^j/h(z), let mu(z)=E J and V(z)=Var J. Differentiation gives z mu'(z)=V(z) and

    L''(-y)=z^2 [mu(z)+V(z)-d-1/(1-z)^2].

Thus only an upper envelope for mu+V is required, not high-degree signed polynomial convolution.

## 2. Convex-order interval lemma (all nonnegative finite polynomials)

For 0<a<=z<=b, let P_a,P_z,P_b be the tilted laws of any fixed nonnegative polynomial. Their means are nondecreasing. Unless the law is degenerate, choose theta in [0,1] with mu_z=(1-theta)mu_a+theta mu_b and let Q=(1-theta)P_a+theta P_b. On the common support the ratio Q(j)/P_z(j) is a positive sum of exponentials in j, hence convex. The set on which Q-P_z<0 is an interval. Outside that interval Q-P_z>=0. For a convex function phi on the real line choose the affine chord through the endpoints of that negative interval (or endpoints lying between the discrete support positions with opposite signs). Then phi minus this chord is nonpositive inside and nonnegative outside. The mass and mean differences vanish, so summing (Q-P_z)(phi-chord) proves E_{P_z} phi<=E_Q phi. The no-negative case is equality; degenerate cases and a=0 follow by continuity (h_0>0 here).

Taking phi(j)=j^2 yields

    V_z+mu_z <= (1-theta)(V_a+mu_a)+theta(V_b+mu_b)
                 +theta(1-theta)(mu_b-mu_a)^2
              <= max(V_a+mu_a,V_b+mu_b)+(mu_b-mu_a)^2/4.

This is a rigorous bound on the ENTIRE interval, not a sampling heuristic. The right endpoint z=1 is harmless for moments; on intervals near 1 the elementary bound V+mu<=d^2/4+d also applies. The lemma is a general reusable tilted-polynomial certificate; novelty of the abstract convex-order fact is not asserted.

## 3. Exact arithmetic implementation

At endpoints a/4096 use integer enclosures of 2^28 z^j obtained recursively by floor and ceiling multiplication by a/4096. Since all h_j are nonnegative, the moments are enclosed by sums of the corresponding lower and upper powers. Let T=2^18. Store integer lower and upper bounds m_lo,m_hi for T mu and upper bound s_hi for T E[J^2], using outward integer division. Then E=T(m_hi+s_hi)-m_lo^2 bounds T^2(mu+V), and Delta=m_hi(b)-m_lo(a) bounds T(mu_b-mu_a). The interval is safe if, strictly,

    (4 max(E_a,E_b)+Delta^2) (4096-a)^2
       < 4 T^2 [d(4096-a)^2+4096^2].

Alternatively the Popoviciu bound certifies if d^2(4096-a)^2<4*4096^2. Bisect otherwise; an unresolved finest interval stops with an explicit INCONCLUSIVE length vector, never a certificate. All successful leaves cover [0,1], implying strict negativity on the entire open axis.

Five exact prefix sums divide R by (1-z)^5; the tail must vanish. The initial absolute coefficient sum is <=742, so all intermediate prefix sums fit int64 (bound 742*binom(60,5)). For moment accumulation, h(1)<=binom(55,5) and d<=50, so all power-weighted sums are below binom(55,5)*50^2*2^28<2^63. The scaled ratios fit int64 even using the crude denominator bound 2^28; the squared ratios and interval comparisons fit signed int128 (crude upper bound 2^116). There is no floating-point sign decision.

## 4. Complete census and reproducibility

Positive lengths with total at most 55 are generated by recursion and exact lexicographic orbit pruning. A prefix is discarded only if a code-preserving permutation is already lexicographically smaller at the first differing, fully known position. All nonzero weighted codewords must have length >=3. Previously certified simple assignments with spread<=2 or min>=5 are skipped; all other simple assignments are newly certified. Independent Burnside counts of ALL positive length-vector orbits, by the cycle sizes of every column permutation, agree for every core.

| p | total orbits | nonsimple | prior simple | newly certified |
|---|---:|---:|---:|---:|
|5|44950|27612|5356|11982|
|6|2490377|1104353|85792|1300232|
|7|65748484|19327956|401789|46018739|
|8|1096165266|198693308|650668|896821290|
|Total|1164449077|219153229|1143605|944152243|

9,683,697,965 certified interval tree nodes, 6,258,077,347 enclosed endpoint moments; maximum dyadic depth 6, no unresolved cases and no witnesses. The 26 exact core IDs (Agent35's lexicographic ordering) are 0,2,5,7,8,14,15,16,17,39,42,43,44,45,47,49,50,57,58,59,60,61,62,64,65,66. This is a new bounded exact exclusion and a different proof method, not a fresh independent review of the inherited core classification.

Replay with Python 3, NetworkX and NumPy, C++17 assertions enabled, from sims/:

    python3 prepare_moment_rank5_agent45.py cores.txt
    g++ -std=c++17 -O3 -march=native rank5_moment_agent45.cpp -o moment
    for i in 0 2 5 7 8 14 15 16 17 39 42 43 44 45 47 49 50 57 58 59 60 61 62 64 65 66; do
      ./moment cores.txt "$i" 55 1 > "core-$i.log"
    done
    python3 prepare_moment_rank5_agent45.py cores.txt 8 core-*.log

[Exact moment verifier](../sims/rank5_moment_agent45.cpp), tested source blob 823762274fcad3d98764320cde071ebdf3c18b5f. [Preparation/Burnside checker](../sims/prepare_moment_rank5_agent45.py), tested source blob 1877aef748fd9e46a1cb57ef079245b660b2e994. Core generation locally reused the relevant functions from Agent35's generator, pinned blob d0736941a6c4e262b9a11e8e8becee8848a4fa45; reproduced the 71 cubic kernels, 2855 normalized spanning sets, 67 types and exact group counts. The analytic lemma and completeness correspondence are ordinary mathematical proofs, not Lean-formalized. Larger p remains open outside prior regimes. Companion priority/review pending; unrestricted original excluded from count by the existing prior-art disposition.
