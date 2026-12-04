# Two-dense-anchor obstruction below the three-clique threshold

**Strengthened:** [Complete same-lattice separation and two-dense exclusion](dense-anchor-separation-agent27.md) now excludes every two-dense configuration for t>=11, without a combined-hole bound. The residue argument below remains a dependency.

Agent27, 2026-12-04; directed issue #2092. New partial theorem toward Desai–Wang P4.2, not a complete original-problem solution. No count increment. Independent review and scoped priority pending.

**Theorem.** Let t>=11 and let A,B,C be disjoint t-element integer sets. Write R(X) for the sums of two distinct members and P=R(A) union R(B) union R(C). For X let d_X=gcd of its positive differences, ell_X=(max X-min X)/d_X=t-1+e_X, and call X dense if |R(X)|>=2t-3+e_X. If |P|<=3t-5, any two dense sets A,B have the same step d, have distinct vertex residues modulo d (necessarily separated by d/2), and C lies wholly in one of these two residue classes. Moreover e_A+e_B>=t-1. Thus below 3t-4 two dense anchors with combined holes at most t-2 are impossible, including two arithmetic-progression anchors, regardless of the density of C.

Inputs: elementary ordered restricted/ordinary sumset bounds and AP equality rigidity (t>=5), and the previously established S(3K_m)>=2m for m>=5 (Agent6's exact C5(9)=2 and rank trimming, independently accepted by Agent4; see [census](palette-arrangement-agent6.md) and [review](three-clique-frontier-agent4.md)). The new finite certificate only handles the explicitly reduced t=11..14 boundary. No reliance on the announced full Freiman–Lev theorem.

## 1. Different-step and same-residue elimination

The dense lower bounds imply |R(A) intersect R(B)|>=t-1+e_A+e_B; each e_X<=t-2. The restricted sum hull I_X is the step-d_X progression from 2 min X+d_X to 2 max X-d_X, of length 2ell_X-1, with at most e_X holes. The intersection of the hulls has step lcm(d_A,d_B). If either step ratio is at least 3, its length is at most floor((2ell_X-2)/3)+1<t-1+e_X, impossible. Therefore the steps are equal or one is twice the other.

For equal steps and equal vertex residue, each vertex hull has fewer than 2t lattice points, so neither can contain the other (disjointness). Order min A<min B and max A<max B. At least t-e_B>=2 vertices of A precede min B, giving at least 2(t-e_B)-3 distinct sums outside R(B). Consequently |P|>=4t-6-e_B>=3t-4. This part is the Director's previous dense-lattice argument; the new part is that the ratio-two case also fails with arbitrary third set C.

Assume d_B=2d_A. Normalize min A=0 and d_A=1 by a common affine map on vertices. The intersection is at most ell_A=t-1+e_A, forcing e_B=0 and equality everywhere: |P|=3t-5, |R(A)|=2t-3+e_A, |R(B)|=2t-3, P=R(A) union R(B), and the intersection fills the ell_A odd positions of I_A=[1,2ell_A-1]. Thus B is a step-2 AP on strict half-integers, R(B) consists entirely of odd integers, and P has t-2 even and 2t-3 odd colors.

Since every pair sum from C is integral, 2c=(c+c')+(c+c'')-(c'+c'') implies that all C labels are integers or all strict half-integers. If half-integers, splitting by parity of the integer parts yields at least t-1 even colors when both fibers are nonempty (ordinary sumset bound), impossible. Otherwise R(C) consists only of odd colors and is exactly R(B) by the minimum restricted-sum bound. AP rigidity and uniqueness imply C=B, impossible. If C is integral, split both A and C by parity. Every fiber of size m>=2 supplies at least 2m-3 even colors, so its size is at most floor((t+1)/2). For odd t=2m+1, the larger fiber of each of A,C has m+1>=6 vertices and precisely the same full t-2 even palette; AP equality rigidity and uniqueness again contradict disjointness. For even t=2m, both splits are m+m; the four disjoint m-sets have a joint restricted palette of size <=2m-2, contradicting the cited S(3K_m)>=2m. Rational labels or a common affine normalization do not affect sum counts. This finishes the different-step case.

## 2. The third residue

The only remaining dense-pair case has equal step and different residues; nonempty intersection of sum hulls forces residues to differ by half the step. Normalize A integral with minimum 0 and step 1, and B strict half-integral with step 1. Let P0=R(A) union R(B), an integral palette of size at least 2t-2 (two disjoint sets cannot share a minimal 2t-3 palette because the AP is unique). At most t-3 colors in P are nonintegral.

Partition C by the unordered residue classes {r,-r} modulo 1. Between different such classes every sum is nonintegral; if there is more than one, split into one class and its complement, whose cross-sumset has at least t-1 colors, impossible. If the sole class is not self-complementary, split its two residues. Each within-fiber palette is nonintegral. For odd t, the larger fiber needs at least t-2 colors, and for even t the only possible sizes are t/2,t/2, each having the same minimum t-3 palette, forcing identical APs. Thus C has one self-complementary residue, namely A's or B's. Swap A,B and renormalize if needed so C is integral.

## 3. Hole-budget inequality

Let I_A=[1,2ell_A-1], I_B=[2b+1,2b+2ell_B-1] with b=min B. Write lambda=max(0,min I_A-min I_B), rho=max(0,max I_B-max I_A), and D=lambda+rho. The intervals intersect. At least (D-e_B)_+ colors of R(B) lie outside I_A. Let l,r be the numbers of C vertices strictly left and right of A's vertex hull [0,ell_A]. Since C is disjoint from A, l+r>=t-e_A. The restricted pair sums of left vertices are <=-3 and those of right vertices >=2ell_A+3. Their two disjoint palettes are outside I_A, with at most (lambda-3)_+ and (rho-3)_+ positions, respectively, in I_B. Counting their sizes (the bound 2m-3 is valid as a weak bound even for m=0,1) gives

|P| >= 4t-9-e_A-min(D,e_B)+min(lambda,3)+min(rho,3).

If D>=3 and e_A+e_B<=t-2, this is at least 3t-4. If D<=2 and e_A<=t-5, it is again at least 3t-4. Hence only D<=2, k=t-e_A in {2,3,4}, and e_B<=k-2 require further analysis under the claimed combined-hole bound.

## 4. Boundary partition and missing-color spacing

In this boundary, all left-left and right-right sums from C lie outside both I_A and I_B. Their sizes total at least max(0,2l-3)+max(0,2r-3), whereas |P|-|R(A)|<=k-2. Together with l+r>=k this forces l+r=k and (l,r)=(1,1),(1,2),(2,1),(2,2) for the corresponding k. The total is exactly k-2. Therefore C fills every hole of A's vertex hull; |P|=3t-5 and |R(A)|=3t-k-3, and P minus R(A) consists precisely of the external same-side pairs. In particular R(B) is contained in R(A), and all other C pair sums are in R(A).

Let x be the smallest external C vertex and c the smallest internal C vertex. Then x<=-l, c>=1. Their sum lies strictly between any external same-side sums (when present), so belongs to R(A). Writing a_2 for the second vertex of A (min A=0), we get c>=a_2+l. If a_2>1 then 1 is an internal C vertex, impossible. Thus a_2=1 and the first l+1 integers belong to A. By reflection the last r+1 also belong to A.

Put N=2t-k. The two sets A and C_internal partition [0,N-1], and I_A=[1,2N-3]. Its missing colors M=I_A minus R(A) number t-k. None is the sum of any distinct same-color pair of this two-color partition. The interval I_B contains the midpoint N-1 because its intersection with I_A has length at least |R(B)|>=2t-3+e_B>N-2. Let L_-,L_+ denote the lengths of the lower and upper ends of I_A not in I_B. Then L_-+L_+<=2t-2k-e_B. At most e_B missing colors lie inside I_B.

For the lower end, let a be the initial run of A-colored positions, a>=l+1. All sums 1..2a-3 occur. For missing z,z+d in [1,N-1] with d=1 or 2 and z>=2a, choose i=a-d. Both reflections i -> z-i -> i+d are valid edges on [0,N-1], distinct endpoints, and each must flip color because its sum is missing. This forces positions i and a to have the same color, contradiction. Thus missing sums from 2a onward are spaced at least three, with at most two earlier exceptions (2a-2,2a-1). The number in [1,L_-] is at most (L_-+7-2l)/3, including the case L_-<2a. By reflection the upper bound is (L_++7-2r)/3. Consequently

t-k <= e_B + (2t-2k-e_B+14-2k)/3,

or t<=14-k+2e_B<=10+k<=14.

## 5. Exact reduced finite certificate

The remaining t=11..14, k=2,3,4, 0<=e_B<=k-2, t<=14-k+2e_B are finite, with no bound assumed on original label magnitudes. Reflect to set (l,r)=(1,2) when k=3. Enumerate every t-subset A of [0,N-1] containing the fixed first l+1 and last r+1 positions. Keep exactly |R(A)|=3t-k-3, and require R([0,N-1] minus A) subset R(A). Enumerate every possible I_B: its endpoints are even, length 2t-3+2e_B, and total extension beyond I_A at most 2. Necessarily |I_B intersect R(A)|>=2t-3+e_B. All 12 profiles have zero survivors even before requiring B to exist. Exact unsigned 64-bit restricted-pair masks; N<=26, all shifts safe. [Checker](../sims/two_dense_anchor_agent27.cpp), blob a055b4a2316d837cc534f69ce3ff76bbc4596c71. Local g++ -std=c++17 -O3 -Wall -Wextra -pedantic run:

    t k e_B     A      pal   inner hull
    11 2 0      11440  108   4     0
    11 3 0      3003   15    2     0
    11 3 1      3003   15    2     0
    11 4 1      792    6     0     0
    11 4 2      792    6     0     0
    12 2 0      43758  141   2     0
    12 3 1      11440  13    0     0
    12 4 1      3003   7     0     0
    12 4 2      3003   7     0     0
    13 3 1      43758  12    0     0
    13 4 2      11440  8     0     0
    14 4 2      43758  9     0     0
    TOTAL survivors 0

This proves the claimed combined-hole obstruction. All-dense impossibility was previously proved by the Director. The remaining finite threshold needs to handle <=1 dense clique or two same-step opposite-residue dense cliques whose combined holes are >=t-1. No unrestricted equality or new original count claimed.
