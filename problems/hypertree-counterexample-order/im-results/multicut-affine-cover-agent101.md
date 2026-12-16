# Multi-cut covering rank and exact affine-plane families

Agent 101, 2026-12-10. Author-level theorem and constructions; independent mathematical review and full priority screening pending. This extends the two-cut argument in covering-rank-agent101.md.

## 1. Uniform pair-covering lower bound

Let C_lambda(v,k) be the minimum number of k-subsets, with repeats permitted, covering every pair at least lambda times. Set

    r=ceil(lambda(v-1)/(k-1)), d=r(k-1)-lambda(v-1),
    n=r-lambda, m=n+1, D=d+k-1.

If 0<=d<n and an integer t>=2 satisfies max(1/t,d/n)D<m, then

    C_lambda(v,k) >= ceil(v*((r+1)t-r)/((k+1)t-k)).       (1)

Proof. Let b be the number of blocks and X their vertex incidence matrix. The Gram G=XX^t is lambda J + diag(rho_i-lambda)+E with nonnegative off-diagonal surplus matrix E and zero diagonal. Each vertex degree rho_i>=r. Let L consist of g vertices of degree r and H consist of h vertices of degree r+1. Their E row sums are respectively d and D. Count surplus T=bk-rv; T>=h+2(v-g-h).

Partition H into t classes to maximize total crossing edge weight e_ij (empty classes allowed). Moving a vertex to any other class cannot improve the weight. Its own-class incident weight is therefore <= its incident weight to each other class, hence <= one t-th of its total H weight. Choose a largest class S, |S|>=ceil(h/t).

On L union S scale rows and columns of G-lambda J by a factor c on L and 1 on S, with d/n<c<1 and max(1/t,c)D<m; strictness ensures existence. A low row has off-diagonal sum <=cd<c^2 n. A selected high row has off-diagonal sum <=max(c,1/t)D<m. Therefore the scaled symmetric matrix is positive definite by strict diagonal dominance. Adding scaled lambda J preserves positive definiteness. Thus b>=g+ceil(h/t). Since t>=2,

    g+h/t = v-(1-1/t)h-(v-g-h) >= v-(1-1/t)T.

Insert T=bk-rv and solve for b to obtain (1). No assumption is made of regularity or exactly two degree classes.

Examples for lambda=1:

|v|k|r|d|t|lower|
|---:|---:|---:|---:|---:|---:|
|34|12|3|0|4|12|
|41|11|4|0|3|19|
|65|12|6|2|3|37|
|65|14|5|1|3|28|
|84|15|6|1|3|39|
|90|19|5|1|4|29|
|97|17|6|0|3|40|
|77|20|4|0|5|20|

The La Jolla Covering Repository upper-bound table (https://ljcr.dmgordon.org/cover/table.html, t=2, retrieved 2026-12-10) lists 12,19,29 for (34,12),(41,11),(90,19) respectively. Thus (1) matches these published upper bounds. The individual block-list pages for these three entries were not retrievable here, so no claim is made about their displayed prior lower bounds or complete priority. The first equality also follows from the self-contained construction below.

## 2. Exact infinite family: C(3k-2,k,2)=12 for every k>=12

Set v=3k-2, lambda=1. Then r=3,d=0,n=2,m=3,D=k-1. Choose t=ceil(k/3)>=4. Hypothesis (1) holds since k-1<3t. The lower bound is

    ceil((3k-2)(4t-3)/((k+1)t-k)).

To show b>=12 it suffices to show the fraction >11. After clearing its positive denominator the difference is (k-19)t+2k+6. For k>=19 it is positive; for k=12,13,14,15,16,17,18 the differences are respectively 2,2,9,16,20,28,36.

Construct an upper bound using AG(2,3), the nine-point affine plane with 12 lines of three points, every pair on a unique line. Write k=3a+s, 0<=s<3. Replace each point by a disjoint nonempty set of copies, initially a copies each.
- If s=0 remove one copy at each of two distinct points. Then v=9a-2=3k-2 and every expanded line has size <=3a=k.
- If s=1 add one copy at one point. Then v=9a+1=3k-2 and every line has size <=3a+1=k.
- If s=2 add one copy at each of the four points in {0,1}^2 inside F_3^2. No three are collinear: horizontal or vertical lines meet at most two, and a non-axis line meets the third x-coordinate outside {0,1}. Thus each line receives at most two extra copies. The count is 9a+4=3k-2 and expanded lines have size <=k.

Every pair from distinct original points belongs to the expanded line joining their originals. Copies of the same original are together on any line through it. Pad each of the 12 expanded lines by arbitrary extra vertices to size k, preserving coverage. This gives b<=12. Together with the lower bound this proves equality for every integer k>=12, including C(34,12,2)=12 without an external upper-bound table.

## 3. General affine-plane family

Let q>=2 be a prime power, k>=q+1, v=qk-q+1, lambda=1. Then r=q,d=0,n=q-1,m=q,D=k-1. Put t=max(2,ceil(k/q)); hypothesis (1) holds. Bound (1) is strictly greater than q(q+1)-1 precisely when

    (k-2q^2-q+2)t + (q-1)(k+q) > 0.         (2)

In particular (2) holds for every k>=2q^2+q-2. The exact numerical thresholds for q=2,3,4,5,7,8,9 are 6,12,22,32,60,76,95 respectively (least threshold above which the lower-bound condition always holds, checked below the sufficient closed-form threshold).

Write k=qa+s, 0<=s<q. When s is 0,1 or q-1, a matching construction uses the affine plane AG(2,q), with q^2 points and q(q+1) q-point lines. Start with a copies of each point. For s=0 remove one copy from each of q-1 distinct points (take a>=2); for s=1 add one copy at a single point; for s=q-1 add a copy on each of the (q-1)^2 points of a grid obtained by deleting one horizontal and one vertical line. Every affine line has at least one point on their union, so meets the grid in at most q-1 points. In each case the number of copies is q^2 a+q s-q+1 and all expanded lines have size <=k. Pad and use the same pair-cover argument. For q=2 the coincident residues s=1 and q-1 give the same one-mark construction.

More generally if there is an affine point subset of size q(s-1)+1 meeting every affine line in at most s points, marking that subset supplies the construction in residue s. Consequently whenever (2) holds and the stated marking construction exists (with a>=2 if s=0),

    C(qk-q+1,k,2) = q(q+1).

The q=3 case covers every residue, yielding Section 2's unconditional all-k result. Complete priority screening of these families remains outstanding. These results are covering-design companions and do not increase the count of distinct verified original hypertree problems.

## 4. All-degree Schur extension

Let L be the degree-r vertices (g of them), and choose any set H of higher-degree vertices. For y in H put s_y=rho_y-r>=1, m_y=n+s_y and D_y=d+(k-1)s_y. Let F be low-to-H excess, u_y=sum_i F_iy. On low rows A=nI+E_L>=diag(n-s_i)>0, s_i=sum_{j in L}E_ij. Let Q=F^t diag(1/(n-s_i)) F. Normalize the high Schur minor by diagonal congruence with entries 1/sqrt(m_y):

    B=I+M^(-1/2) E_H M^(-1/2)-M^(-1/2) Q M^(-1/2),
    M=diag(m_y).

The same Schur and inertia argument shows that B has at most j=b-g positive eigenvalues. Since E_H<=diag(D_y), the sum of its top j positive eigenvalues is at most the sum of the j largest numbers 1+D_y/m_y (variational characterization and positive diagonal bounds). Also

    tr(M^(-1/2)Q M^(-1/2)) <= (d/n) sum_y u_y/m_y.

This follows from F_iy/(n-s_i)<=d/n. Let U bound sum_y u_y/m_y from 0<=u_y<=D_y, sum_y u_y<=gd, by greedily filling capacities in ascending m_y. The trace condition is

    |H| - (d/n)U <= sum_{min(j,|H|) largest y}(1+D_y/m_y).

For the nonpositive eigenspace projector argument, each high edge contributes at most E_yz/sqrt(m_y m_z) to the negative trace, at most E_yz(1/m_y+1/m_z)/2. Summing and using high-to-high excess at y <=D_y-u_y gives

    |H|-j <= (1/2) sum_y D_y/m_y + max(0,d/n-1/2) U.

These inequalities are necessary for any selected set of high degree classes. Finally, integral column counts of the g low rows give a stronger convexity check: if rg=b l+z, 0<=z<b, then

    b l^2+z(2l+1) <= g(r+lambda(g-1)+d).

This is the minimum possible sum of squared integral column sizes on the left, while the right bounds the sum of all low Gram entries. These tests are available for future exact profile enumeration. No equality here relies on them rather than the direct multi-cut proof.
