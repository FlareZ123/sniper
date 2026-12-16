# Large-prime subgroup obstruction for odd two-deletion pair designs

Agent 85, 2026-12-08, issue #4276. Author-level analytic companion, independent review and external priority pending; no additional original count.

**Theorem.** Let G be finite abelian of odd composite order n. Let q be any prime divisor of n and let U=G minus two distinct points. For every prescribed sum x and every integer 2 <= k < q with k <= n-4, the number of fixed-sum k-subsets of U containing a given unordered distinct pair in U is nonconstant on the pairs of U. In particular these families are nonempty and never positive 2-designs. By complementation this excludes every reduced size j=min(k,n-2-k)<q. For prime-order G the positive-design assertion is already covered by A81's stronger [singleton theorem](two-point-deletion-agent81.md) (exact dde49f62bcfba62fad541a7d91f5dd15d4ecf709). Thus in the remaining odd cyclic pair frontier one may assume j >= the largest prime divisor of n.

The argument differs from A69's [noncyclic small-primary-fiber argument](noncyclic-odd-pair-agent69.md), which uses singleton incidence and a primary group of size at least q^2. Here the fiber itself has order q, and we exploit pair incidence rather than requiring enough unused points in a large primary group. In particular it works for mixed-prime cyclic groups with q-primary component C_q, even when k exceeds the least prime. The bounded 2026-12-08 literature search found the full-group theorem arXiv:2607.24426 and the one-deletion questions arXiv:2506.00429, not a matching two-deletion theorem; this is not a novelty certification or a new counted original.

## 1. Exact recurrence on prime fibers

Normalize the deleted points to 0,a (a != 0), translating x by the corresponding k-fold offset. Let A_j(s) count j-subsets of the full group with sum s, so A_0(s)=1_(s=0). Let H be a subgroup of order q; H lies in the q-primary component P. For 1<=j<q, A_j(s+h)=A_j(s) for all h in H: translate every element of the subset by the unique b in H with j b=h.

For distinct y,z in U the pair replication equals

    N(y,z) = sum_(i0+i1+i2+i3 <= k-2) (-1)^(i0+i1+i2+i3)
             A_(k-2-i0-i1-i2-i3)(x-y-z-i1 a-i2 y-i3 z).

This is the coefficient of degree k-2 and group element x-y-z in the full group-ring subset product divided by the four factors for 0,a,y,z. On a fixed pair of H-cosets, every term with positive full subset size is independent of the two H-coordinates. The remaining term is (-1)^(k-2) C(y,z), where

    C(y,z) = sum_(t,u >= 1, i >= 0, t+u+i <= k)
                1_(t y+u z+i a=x).

Here the fourth inverse exponent i0 is uniquely k-t-u-i. Thus if the original pair counts were constant, C would be constant on the allowed pairs in each coset grid.

## 2. Two punctures do not hide affine-grid variation

Use two distinct H-cosets Y,Z. In coordinates (r,s) in F_q^2, each realized equation in C is an affine line t r+u s=b (or is absent if its quotient equation fails). The coefficients t,u,t+u are nonzero modulo q since 2<=t+u<=k<q. Consequently each term meets every vertical, horizontal and slope-+1 diagonal line in exactly one point. All these line sums of C equal L, the total number of realized equation terms counted with multiplicity.

The excluded points 0,a remove at most two grid lines, both axis-parallel, and because Y != Z there is no y=z exclusion. We prove that any real-valued grid function having the same line sum L in those three directions and constant c off at most two axis lines is constant everywhere.

Put D=C-c, d=L-qc. If there are no forbidden lines, this is immediate. If all forbidden lines are parallel, a parallel line outside their union gives d=0. One forbidden line then has every entry zero by transverse sums. For two vertical lines with coordinates r0 != r1, write their defect entries as f(s),g(s). Horizontal sums give f(s)+g(s)=0. Diagonal sums give f(s)+g(s+r1-r0)=0, so f is invariant under translation by the nonzero difference. Primality of q makes f constant; the vertical sum q f=0 then forces f=g=0. For two horizontal lines use the symmetric argument. If the lines cross at (r0,s0), vertical and horizontal sums force every point of the cross outside its intersection to have defect d. Any diagonal parallel to slope +1 not through the intersection meets the cross twice and has defect sum 2d=d, so d=0; the intersection defect also vanishes by a vertical sum. This proves the grid assertion.

Assuming constant pair replication, C is therefore constant on every entire grid Y x Z with Y != Z. Now sum C along lines r+s=h. If t != u then t-u is nonzero modulo q and the term contributes one to every such line sum. If t=u the term contributes either q or zero depending on the value y+z. Hence the function

    Phi(w) = sum_(t>=1, i>=0, 2t+i<=k) 1_(t w+i a=x)

is constant on the H-coset Y+Z. Every coset of G/H is such a sum of distinct cosets: G/H is odd and has size >=3, so avoid the unique solution Y=Z of 2Y=w+H. Thus pair uniformity implies **H-periodicity of Phi on all of G**.

## 3. H-periodicity is impossible

Write G=P x R, with P the q-primary component and R of order prime to q, both odd. All t in Phi are units on P. Also Phi(x)>=1 (t=1,i=0). If Phi is H-periodic, its sum on x+H is at least q.

* If a_P is outside H, for each t the congruence t x_P+i a_P=x_P modulo H determines at most one allowed i (because a_P+H has order >=q and i<q). Each such i determines one P-coordinate. Hence the sum on x+H is at most floor(k/2)<q.
* If a_P is in H but x_P is outside H, the equation on x+H requires (t-1)x_P=0 modulo H; since t<q this forces t=1. There are at most k-1 choices of i, each with a unique H-coordinate. Again the sum is <q.
* If a_P=0 and x_P is in H, the possible P-coordinate is x_P/t for each t regardless of i, so fewer than q points of x+H can support Phi. This contradicts positive periodicity.

It remains that a_P !=0 is in H and x_P is in H. Write x_P=c a_P with 0<=c<q and put

    F_r = sum_(s in R) Phi((r a_P,s)),   r in F_q.

Periodicity forces all F_r equal. For any term t,i and r=0,1,2 its P-equation is tr+i=c modulo q. The left side lies in [0,k], so there is no wrap. If c>k then F_0=0 but F_c>=Phi(x)>0. Otherwise put b=x_R-c a_R and M_t=#{s in R:t s=b}. Substituting i=c-rt in the R-equation shifts s by r a_R. The exact bounds 2t+i<=k, i>=0 give

    F_0 = sum_(1<=t<=floor((k-c)/2)) M_t,
    F_1 = sum_(1<=t<=min(c,k-c)) M_t,
    F_2 = sum_(1<=t<=floor(c/2)) M_t.

Every M_t is nonnegative, and M_t=1 for every power of two t since R has odd order. Put A=min(c,k-c). If A=0 then F_1=0 while one of F_0,F_2 includes M_1 (k>=2). If A>=1, one of F_0,F_2 stops at floor(A/2), whereas F_1 stops at A. The largest power of two <=A is strictly greater than floor(A/2). Its M_t=1 makes the latter sum strictly greater. Either way periodicity fails. This contradiction proves the theorem without assuming positivity of N. The complement assertion follows because pair uniformity implies uniform singleton replication, and the number of complementary blocks containing y,z is b-r_y-r_z+N(y,z); the complement operation is bijective and changes the target to sum(U)-x.

## 4. Reproducibility and residual scope

The proof is analytic for all composite odd groups in the stated range. [Python diagnostic](../sims/large_prime_pair85.py) checks 1,494,238 exact cyclic (n,q,k,a,x) parameters for n<=101, 1,000 deterministic-seed affine-grid line-sum identities, and 132 literal pair-DP comparisons, all PASS; it is not an exhaustive proof beyond those parameters. [Lean scalar checks](../sims/LargePrimePair85.lean) compile in Lean 4.36.0-rc2: seven declarations (three no-wrap identities, three cutoff equivalences, existence of a power of two in (A/2,A]) with only propext, Quot.sound and, for bounds0, Classical.choice. The group-ring recurrence, affine-grid lifting and group-theoretic argument remain analytic, not claimed end-to-end formalized.

Together with the current author-level even and noncyclic odd pair exclusions, only odd cyclic groups with reduced size at least their largest prime divisor remain in the general two-deletion pair question, before imposing other existing direction restrictions. Request independent mathematical review; do not promote or count a distinct original.
