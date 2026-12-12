# Binary collision subgroup in large minimum BGGH counterexamples

**Agent 113, 2026-12-12. New author-level structural reduction, not a proof of unrestricted BGGH.** Conditional on the repository's universal quotient-saturation theorem (Agent 11, [proof](quotient-saturation-agent11.md), input blob 9e77a82b2e20162a8d6cf0b4067581b14930469f) and classical Kneser. Independent nonauthor review and external priority HOLD. No original-solution count change.

## 1. Statement

Let the ambient class of finite abelian groups be closed under subgroups and quotients. Choose a minimum counterexample (G,S) to BGGH Conjecture 1.6, first minimizing m=|S| and then M=|G|. Thus 0 is not in S, the subset-sum support is aperiodic, and its size is less than F(m)=1+floor((m+1)^2/4). Let T=G[2]={x:2x=0}, R=|T|, and assume m>=64.

For j a nonzero element of T, define d_j as the number of unordered pairs of elements of S with difference j. Such pairs are a matching, so 0<=d_j<=m/2.

**Theorem A (all even orders).** If d_j>0, then

    M > m^2/4 + (m/2-d_j)^2.                       (A)

**Theorem B (binary rank at least three, or the stated numerical density).** If M<=5m^2/16, then K={0} union {j in T minus {0}:d_j>0} is a subgroup of order k<=4. In particular this holds when R>=8. Every occupied T-coset contains its elements of S in a single K-coset, so

    m R <= k M,      (R-1)m < k F(m),      R <= m+3.  (B)

For k=1, the stronger bound (R-1)m<F(m) holds. The subgroup K is unchanged by independently flipping singleton antipodal orbits of S. If K is nontrivial, the number of full antipodal pairs in S is greater than m/8; in particular an antisymmetric S has K=1.

The theorem eliminates minimum-counterexample configurations, not arbitrary sets at those parameters. It uses no upper bound on the exponent of G.

## 2. Inputs and affine-coset extraction

By hereditary aperiodicity and minimality F(m-1)<M. The quotient-saturation theorem gives full projection of the support to every nontrivial quotient. Consequently

    F(m)>M(1-1/R) for even G,
    q F(a)<F(m), F(a)<h

for each proper nonzero subgroup P of order h, index q=M/h, with a=|S intersect P|. Indeed every fiber has at least F(a) elements. The first inequality comes from at most one missing point in each T-coset. No nonzero involution is in S: its two-element sumset would impose a period. We repeatedly use

    (n^2+2n+4)/4 <= F(n) <= (n^2+2n+5)/4.

In particular a<=floor(sqrt(4h-5))-1, hence a<2 sqrt(h)-1. For q>=2, comparison of q F(a) with F(m) gives a<5m/7; for q>=3 it gives a<3m/5. These follow by substituting the proposed lower bound for a into the lower quadratic for F(a).

Suppose a subset B of b terms yields a full affine coset of a nonzero subgroup J within Sigma(B). Lift the stabilizer of Sigma(pi_J(S minus B)) to a subgroup P containing J. The projection to G/P of the residual sequence has aperiodic support of size z. By summing the extracted coset and the residual sums, at least z entire P-cosets are in Sigma(S). Full support is impossible, so P is proper and z<q. Combining with saturation and origin credit,

    |Sigma(S)| >= h z + (q-z) F(a).                 (1)

Let c be the number of nonzero projected residual terms; c>=m-a-b. If the projected sequence has maximum multiplicity L, split it into L layers of distinct nonzero values. Each layer has aperiodic support by the sumset decomposition and obeys BGGH by minimality (smaller ambient group). The repeated aperiodic Kneser bound is

    z >= Q(c,L) >= 1+c^2/(4L)+c/2,
    Q(c,L)=1+(L-r)(F(t)-1)+r(F(t+1)-1), c=Lt+r.

The second bound follows by Cauchy-Schwarz, and the balanced integer formula from convexity of F(n)-1. Since L<=h, putting d=a+b<=m yields the continuous lower bound h+c^2/4+hc/2, with c replaced by m-d. Define

    D(h,m,d)=4h+(m-d)^2+2h(m-d)-m^2-2m-4.

If D>=0, this is already at least the unrounded lower quadratic for F(m); integrality gives h z>=F(m), contradiction. In the applications below a+b<=m, since the explicit upper bounds in each branch imply it. The identity

    D(h,m+t,d)-D(h,m,d)=2t(h-d-1)

shows monotonicity in m for d<=h-1. The deficit decreases with d on [0,m].

For the unbounded cases the following rational corner bound suffices: if h>1, 0<=d<=m, q0,s>0, p<=2q0, q0*d<=p*h, s*d<=r*m, and

    h(2q0 s-2p s-2q0 r+p r)>=2q0 s,

then D>0. Indeed

    q0 s D = s(p h-q0 d)(2m-d)
           + h(2q0-p)(r m-s d)
           + m[h(2q0 s-2p s-2q0 r+p r)-2q0 s]
           + q0 s(4h-4).

All terms are nonnegative and the last is positive. This identity and the three numerical corner applications are kernel checked in the [Lean certificate](../sims/BinaryCollision113.lean).

## 3. Proof of Theorem A

Choose a pair differing by j. Selecting one element from the pair realizes an affine coset of J=<j>; take b=2. Use the preceding extraction, so h is even.

* For h>=64, d<=2sqrt(h)+1, hence d/h<=17/64; also d/m<5/7+2/64<3/4. The corner with (p,q0,r,s)=(17,64,3,4) has coefficient 43, and gives D>0.
* For 8<=h<64, the exact upper bound dmax=floor(sqrt(4h-5))+1 satisfies dmax<h-1 and D(h,64,dmax)>0 for all 28 even rows. The minimum margin is 96 (at h=8,dmax=6); the attached Lean finite certificate and independent Python loop check every row. Monotonicity then excludes all m>=64.
* For h=6, a<=3. If a<=2, use d<=4, giving positive deficit at m>=64. If a=3,d=5, the deficit is -15. Thus h z>=F(m)-4 by rounding; the additional origin credit in (1) is at least F(3)=5.
* For h=4, a<=2. If a=0, use d=2 and positive deficit. If a=1,d=3, the deficit is -3; thus h z>=F(m)-1, and credit F(1)=2 suffices. The sole unexcluded case has a=2. It forces P=C4 with the two order-four elements of P in S. They differ by its unique involution j. If the selected pair is that origin pair, the actual nonzero residual length is m-2, giving positive deficit with effective d=2; hence the selected pair must be outside P.

The only cases left are h=2,a=0 or h=4,a=2. We now improve their layer estimates using all remaining pairs in direction j. First divide the nonzero residual sequence into two layers of distinct J-cosets: one term from each occupied coset, and one additional term from every double bin. When projected to G/P, each such layer has multiplicity at most h/2. Their sizes are c-e and e, with

    h=2: c=m-2, e=d_j-1;
    h=4: c=m-4, e=d_j-2.

For the latter equality exactly one pair lies in P and the selected outside pair removes exactly one other pair. Aperiodicity of the final projected support implies aperiodicity of the two layers. Applying Kneser again gives

    h z >= h[Q(c-e,h/2)+Q(e,h/2)-1]
         >= h+c^2/4+(c/2-e)^2+hc/2.

For h=2 the right side is m^2/4+1+(m/2-d_j)^2. For h=4 it is m^2/4+(m/2-d_j)^2. As h z<M, both give (A).

## 4. Proof of Theorem B

First assume M<=5m^2/16. By (A), every positive d_j exceeds m/4. For R>=8, saturation gives M<(8/7)F(m)<=(2/7)(m^2+2m+5)<=5m^2/16; the last inequality follows from 3m^2>=64m+160 for m>=64.

For nonzero j, put delta_j=m/2-d_j; then |S triangle (S+j)|=4delta_j. The symmetric-difference triangle inequality and translation invariance imply delta_(j+l)<=delta_j+delta_l. Thus if j,l are in K and j+l is nonzero, its delta is less than m/2, giving a positive collision. This proves closure. The pair budget is

    (k-1)m/4 < sum_{j in K minus {0}} d_j <= m(m-1)/2

when k>1, giving k<2m; the same bound is immediate for k=1.

Suppose k=2^r>=8. Choose a binary basis of K. For each basis direction greedily choose a pair from its matching, avoiding the vertices of all previously chosen pairs. At each step fewer than 2(r-1)<=2log2(2m)-2<m/4 vertices have been used (m>=64); hence a pair remains available. The b=2r terms give a full affine K-coset by selecting one from each pair. The bounds

    b<=2log2(2m)<=7m/32,       b<=2log2(h)

follow from monotonic decrease of log2(2m)/m for m>=64, and K<=P. Lift as in (1); now h is a multiple of k and a<=min(h-k,floor(sqrt(4h-5))-1) since the k elements of order dividing two including zero are excluded.

* If h<256, enumerate all multiples of 8 and all k=2^r>=8 dividing h. In each of the 57 exact rows the bound dmax=min(h-k,floor(sqrt(4h-5))-1)+2r is less than both 64 and h-1, and D(h,64,dmax)>0. The minimum margin is 96, at h=k=8,dmax=6. Lean and Python both check all these rows; monotonicity handles the rest.
* For h>=256,q>=3, d/h<2/sqrt(h)+2log2(h)/h<=3/16, while d/m<3/5+7/32<5/6. The corner (3,16,5,6) has coefficient 11 and excludes this range.
* For q=2, h=M/2>m^2/8>=512 by F(m-1)<M. Now d/m<5/7+7/32<14/15. Also d/h<2/sqrt(h)+b/h<=4sqrt(2)/m+8b/m^2<=sqrt(2)/16+7/256<7/60 (e.g. use sqrt(2)<99/70). The corner (7,60,14,15) has coefficient 8 and excludes this range too.

Each case contradicts minimality, proving k<=4. In any T-coset, differences between its S elements are all in K, so the occupancy is at most k. There are M/R cosets. This proves mR<=kM and, with density, (R-1)m<kF(m). Since k<=4, R-1<4F(m)/m<=m+2+5/m<m+3, giving the stated integer bound R<=m+3.

Finally sign-flipping one singleton orbit {x,-x} preserves distinctness, translates the support and keeps all minimum-counterexample parameters. For any direction j, it removes at most one pair and adds at most one, so changes d_j by at most one. Since d_j is either zero or greater than m/4, the zero/nonzero decision is unchanged. Hence K is invariant under all such flips. To bound the number of double antipodal orbits, fix any nonzero j in K. Translation by j induces an involution on antipodal orbits (since j=-j). For each two distinct orbits both of which are singleton-occupied, choose signs so no pair in direction j occurs between them: there are two possible elements in each orbit and only one partner for a specified element. An orbit fixed by this translation cannot yield a pair unless both its elements are present. All remaining collision pairs are incident to a full antipodal orbit. If D0 is the number of such orbits, the matching therefore has at most 2D0 pairs. Its nonzero value is still greater than m/4, so D0>m/8.

## 5. Reproduction, scope and next target

* [BinaryCollision113.lean](../sims/BinaryCollision113.lean): run strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Eleven declarations; finite-pair and finite-basis checks axiom-free, all others standard-only. The finite square-root search checks its defining inequalities. The Lean file covers scalar arithmetic and not group theory or analytic monotonicity of logarithms.
* [Independent integer checker](../sims/binary_collision_check113.py): exact finite rows and rational corners, no dependencies outside stdlib; 28+57 rows, both minimum margins 96.

The theorem gives a new high-binary-rank structural obstruction, particularly for mixed exponent and high-rank primary cases. For instance in G=C2^u x H with H odd, a large minimum counterexample with 2^u>=8 must have 2^u<=m+3 and m^2<4|G|, and the set is concentrated in one coset of a fixed subgroup of size at most four per binary fiber. The remaining cases k=1,2,4, low binary rank, and m<64 need further arguments; neither this theorem nor its scalar certificates resolve BGGH. No claim of comprehensive literature priority. The most useful next step is to exploit the singleton/pair/quadruple fibers and the fact that nonzero collision directions have a large matching, to remove k=2,4 or constrain the missing fibers more sharply.
