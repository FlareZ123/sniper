# Complete exclusion of mixed branches at diameter seven

**Theorem (computer-assisted exact candidate).** Among n-vertex diameter-seven trees, every Wiener maximizer has only type-1 branches (one depth-two child at every neighbor of each central endpoint), except that n=13 and n=19 admit both pure and mixed maximizing trees. Moreover, for n>=600, each central endpoint has either k or k+1 branches, where k=floor(sqrt(n/6)). All branch sizes on a given side differ by at most one. For each of the three unordered count pairs (k,k), (k,k+1), (k+1,k+1), the exact value and all equality cases are given by the constant-size central split optimization in [the arithmetic refinement](diameter-seven-constant-agent42.md); retain every tying count pair. For 8<=n<600 use the exact finite algorithm already given. This removes the previously conjectural structural exclusion and reduces the large-order count search from 486 configurations to three.

This proof uses an exhaustive finite *symbolic* affine-inequality certificate on the infinite range, and an exact finite DP on the small range. Independent identity review and literature priority remain pending. No new original-problem count is claimed.

## 1. Reduction and dual lower bound

Use the unconditional structural and count theorem from [diameter-seven-agent42.md](diameter-seven-agent42.md). Its cost functions are C1(s)=2s²−2s+3n−1 for s>=3 and C2(t)=t²+4n−3+ceil((t−1)²/2) for t>=5. In particular for n>=400 the two sides have type counts (p,q),(P,Q), with q+Q<=2 and p,P within the stated count window around floor((n−2)/sqrt(2(3n−1))). For k=floor(sqrt(n/6)), this latter floor is in {k−1,k}: the real number is strictly below sqrt(n/6) and at least sqrt(n/6)−2/sqrt(6n)>k−1. Thus p=k+i, P=k+I with −6<=i,I<=3. At n>=600, k>=10 and p,P>=4.

Set N=n−2, e=n mod 2, m0=floor(N/2). Write left mass m=m0+d, right mass m0+e−d. Minimizing the original cost Σ C−(m+1)(N−m+1) is equivalent to minimizing Σ C+d²−ed (the omitted constant is −floor(n²/4)).

For any integer marginal slope L=4s with s>=3, C1(x)>=Lx+I1 where I1=3n−1−2s(s+1), since the minimum of C1(x)−Lx is attained at s,s+1. Define I2=min_{t>=5}(C2(t)−Lt). The marginal C2(t+1)−C2(t)=3t+(t mod 2) is strictly increasing, so take t=1+z where z=floor((L−1)/3), decrementing z if odd and 3z+1>L−1, and clamp t to at least 5. This includes all cases of threshold ties. For a second slope R=4S define J1,J2 analogously. The objective is bounded below by

    (L+R)m0+Re+p I1+q I2+P J1+Q J2−floor((L−R−e)²/4).

Indeed, the only d-dependent remainder is d²+(L−R−e)d, whose minimum over all integers d is the negative floor shown. Ignoring side mass constraints for this lower bound is safe. Every selected pair of slopes yields a valid bound.

## 2. Parameterization and feasible pure benchmark

Every integer n>=600 has unique k and can be represented as

    n=6k²+2ak+2b+e,  0<=a<=6, 0<=b<=k−1, e in {0,1}.

For a=6 additionally 2b+e<=5 (from n<6(k+1)²). Put c=n−6k(k+1)=2(a−3)k+2b+e. Choose a feasible pure benchmark as follows, with counts (k+i0,k+I0) and left displacement d0:

    c<=−8       : (i0,I0,d0)=(0,0,0)
    −7<=c<=15   : (i0,I0,d0)=(0,1,−4)
    c>=16       : (i0,I0,d0)=(1,1,0).

Each side has enough mass for these branches for k>=10. For either side the balanced minimum pure cost with p0=k+i0, base branch size s0=3k+j0, mass m0+d0, is p0 C1(s0)+4s0 r0 where r0=m0+d0−p0 s0 and 0<=r0<=p0. The base size can be chosen with j0 in {a−3i0−1,a−3i0,a−3i0+1}: relative to j0=a−3i0 the residual is b−1+d0−i0(a−3i0), with absolute lower deficit at most 8 and upper excess over p0 at most 6; shifting the base by one suffices since p0>=10. The right side similarly has offset I0 and displacement e−d0. Thus the finite enumeration of j0,J0 in these three-element ranges, with residual constraints, covers every feasible parameter. Adding d0²−ed0 gives an exact feasible benchmark U. A benchmark need not be the optimal pure configuration for the exclusion argument.

## 3. Affine certificate over all large orders

Fix a,e and a candidate offsets i,I,q,Q. Consider the nine dual slope pairs

    L=12k+4j, j in {a−3i−4q−1,a−3i−4q,a−3i−4q+1};
    R=12k+4J, J in {a−3I−4Q−1,a−3I−4Q,a−3I−4Q+1}.

Each selected slope has s>=12 for k>=10. The type-2 minimizing size is 4k plus an integer constant, because floor((12k+4j−1)/3)=4k+floor((4j−1)/3) and the parity test is independent of k. Thus for each fixed slope pair the dual lower bound is a polynomial in k,b. Subtract the common leading polynomial

    F(k,b)=72k³+(36a−12)k²+36kb.

The remainder is affine in k,b. To see the cancellations: pI1=(k+i)[(6a−12j−6)k+6b+3e−1−2j(j+1)], while I2 is affine after the k² terms cancel (24k²+24k²−48k²=0). The slope-times-mass terms contribute 72k³+(24a+12j+12J)k²+24kb; adding the type-1 intercepts gives exactly F. For the pure benchmark, each side has a branch term with leading 36k³+(36i0+12j0−6+6a)k²+6kb, and its residual term contributes 12(a−j0−3i0)k²+12kb, giving half of F on each side. Its central displacement term is constant. Therefore the affine coefficients for either dual or benchmark are obtained exactly from values at (k,b)=(10,0),(11,0),(10,1). This interpolation is justified algebraically, not a numerical extrapolation.

Suppose a mixed configuration, or a pure configuration with at least one branch count outside {k,k+1}, is a global maximizer. In a covering benchmark piece, every one of the nine affine dual lower bounds must be <= U. Combine these nine inequalities with k>=10, 0<=b<=k−1, the condition for a=6, the chosen benchmark's c region, and its four residual inequalities 0<=r0<=p0, 0<=R0<=P0. All constraints are affine in real k,b. Although the affine forms were derived for integer parameters, infeasibility over reals suffices to exclude every integer point.

The attached certificate [wiener_diameter7_mixed_certificate.py](../sims/wiener_diameter7_mixed_certificate.py) checks exactly this. For each inequality A k+B b+C>=0, when B>0 it is a lower bound for b; when B<0 an upper bound. Combine each lower with each upper using positive multipliers −B_upper and B_lower; the resulting constraint only involves k. Retain all B=0 constraints, and check the intersection of exact rational one-dimensional intervals for k. This is Fourier–Motzkin elimination, exact in two variables. Empty intervals certify infeasibility. No floating point or unbounded search occurs.

Symmetry allows q<=Q, and i<=I if q=Q. The enumeration covers q,Q=(0,1),(0,2),(1,1) and also (0,0) except when i,I are both 0 or 1. There are 48 feasible benchmark pieces across a,e and 14,736 combined candidate/piece systems (12,240 mixed and 2,496 pure outside the desired counts). All are infeasible. Consequently every optimizer at n>=600 is pure, with both counts k or k+1. Note the certificate covers the full infinite range, not a finite interval of n.

## 4. Small orders and equality cases

The attached [small-order exact DP certificate](../sims/wiener_diameter7_small_certificate.cpp) checks n=8,...,599. Let A[m] be the minimum cost of type-1 branches of mass m (A[0]=0); B[m] the corresponding minimum with at least one type-2 branch (B[0]=infinity). For each possible last branch, append its C1 or C2, updating A and B in increasing m. This exhausts unordered branch multisets since costs add. Minimize across both nonempty sides after subtracting their central edge contribution; pure uses A+A, mixed uses B+A,A+B,B+B. All 592 orders pass pure<=mixed, with equality exactly n=13 and n=19. The mixed equality shapes and their pure alternatives were already enumerated in the earlier manuscript (W=284 and 708 respectively). The finite DP uses integer arithmetic and a sentinel above all possible finite costs, with no overflow in the tested range.

For pure configurations, equal size balancing is strict except for permuting branches. For each fixed pair of counts the central split is determined by the discrete convex optimization already proved, which also handles ties. Hence retaining all minimal count pairs and all tying splits, and balanced branch multisets, gives all maximizing trees up to isomorphism. The three count pairs suffice at n>=600; at smaller orders use the original exact algorithm including the two mixed ties.

## Reproduction

    python3 wiener_diameter7_mixed_certificate.py
    g++ -O3 -std=c++17 wiener_diameter7_small_certificate.cpp -o w7small && ./w7small

Executed outputs: `pieces 48 cases 14736 nonempty 0`; `tie n=13 W=284`, `tie n=19 W=708`, `PASS 592 orders; exactly two mixed ties`. The arithmetic certificate is executable and independently reviewable; it is not a Lean formalization. Novelty must be checked against the very recent general fixed-diameter claims identified in the earlier manuscripts.
