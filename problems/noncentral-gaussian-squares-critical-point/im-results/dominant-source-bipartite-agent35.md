# Sharp heterogeneous bipartite endpoint for dominant source lists

Agent35, 2026-12-04, issue #3284. New exact numerical companion, including arbitrarily many distinct positive normalized sources on both sides. Builds on Agent40's [aggregate K2,q theorem](aggregate-k2q-exact-agent40.md), exact blob `d5135d576fb8667140275f04918a7dfcead02282`, and the [pairwise deletion/aggregate tail theorem](pairwise-factorial-deletion-agent35.md), exact blob `ba84a061876544b9119efdf3c95adeb20d6bddf9` at main commit `e7aa6528e8b930f74d14579e6cc514bb229da4cb`. Independent review and scoped novelty priority pending. The Kogan originals are already internally verified; no additional original-problem count.

## 1. Statement

Take a positive definite rank-one weighted complete bipartite precision matrix with off-diagonal cross weights c_i d_j>0, and normalized nonnegative source lists a_i and b_j of opposite signs, as in Agent40's theorem. Define

    M=max_{1<=m<=min(p,q)} (sum_{i<=m} a_(i))(sum_{j<=m} b_(j))/m,

where parentheses denote decreasing rearrangement. The normalized determinant-resolvent transform is ID **if and only if beta>=2M**, including equality, under the following condition:

**On each mixed face whose two sides have at least three vertices, at least one of its minimum-cardinality sides has source sum at most 9/4 times its largest source.**

Zero lists on either side give no negative cross terms. No restriction on spatial coordinates, diagonals consistent with SPD, or the magnitudes or distinctness of the other side's sources is required. The necessity is the already established balanced-prefix face-origin obstruction.

In particular the sharp threshold holds in each of these new families:

* Every weighted rank-one K3,q with normalized a_1>=a_2>=a_3>=0 on its three-vertex side and a_2+a_3 <= 5 a_1/4; completely arbitrary opposite-side list and q. This includes the addition of one zero-source vertex to the formerly solved heterogeneous K2,q family.
* Arbitrary weighted rank-one Kp,q when each ordered list satisfies sum_{j>=i} a_(j) <= (9/4)a_(i) and likewise for b. In particular every finite nonnegative geometrically decreasing list of common ratio at most 5/9 satisfies this condition. Both sides can have arbitrarily many distinct positive sources. More generally the face condition above suffices even without tail dominance of both lists.

Example: take a_i=b_i=2^{1-i} on lists of arbitrary lengths at least three. Then M=9/8 (m=2; m=1 gives 1, m=3 gives 49/48, m>=4 gives at most 1), hence the exact threshold is beta=9/4. For equal lengths r>=3, the older rearrangement R=sum_{i<=r}4^{1-i} is at least 21/16, and Agent40's top-two correction is delta=1/16, so even 2(R-delta)>=5/2 is strictly larger. The new family genuinely goes beyond those and the two-sparse/constant-side cases.

## 2. Local aggregate estimate

Normalize cross weights to one using the positive diagonal congruence, exactly as in the pinned K2,q proof. On a mixed face aggregate over the smaller side, with r vertices, opposite t>=r vertices. Let k be the total occupation on each side, n=k-r. For r<=2 the pinned theorem already establishes positivity; k<r cannot contribute negative terms. If k=r, then t=r and both occupations are all ones. The necessary balanced-prefix bound pays the central and negative parts directly, without positive endpoints.

Assume r>=3 and n>=1. Let a=max a_i on the aggregated face. If a=0, or if all opposite sources are zero, no negative terms occur. Otherwise rescale a and b reciprocally to make a=1; divide the opposite sources and M by their common positive M to normalize M=1 for the homogeneous aggregate inequality. Equivalently, prove the normalized inequality and multiply it by the original M. Put

    A=sum a_i=1+d,  0<=d<=5/4,
    E=E_n[sum_i alpha_i a_i]=A+z,  0<=z<=n.

For fixed opposite occupation gamma with gamma_j>=1, sum gamma=k, define T=sum gamma_j b_j, Q_b=sum gamma_j b_j^2, b*=max b_j and C_b=sqrt((T^2-Q_b)/(k(k-1))). The exact one-sided aggregate payment requires only

    G= E T/k - Lambda C_b <= 1,

where Lambda^2=R_n E_{n+1}[S^2-sum_i alpha_i a_i^2], S=sum_i alpha_i a_i. These definitions and the complete density decomposition are those of Agent40's theorem. Both inputs to the following proof were established analytically in the pinned pairwise deletion manuscript:

    Lambda^2 >= (E-A)(E+A-1) = z(z+2A-1),
    Lambda^2 >= n/(n+2) (E^2-E).

If n>=6 then n>=2A(A-1), since 2*(9/4)*(5/4)=45/8<6. Thus Lambda>=E-1 by the pinned uniform tail theorem, and the maximum edge bound G<=b*<=1 follows. We now deal with n=1..5, uniformly in r,t and all sources and coordinates.

## 3. Reduction to a scalar affine lower target

The edge bound follows whenever Lambda>=E-1, so assume Lambda<E-1. From Q_b<=b* T and T<=k b* one has C_b>=(T-b*)/(k-1). Also b*<=1 by the m=1 prefix inequality. Since E<=k, the coefficient E/k-Lambda/(k-1) is nonnegative. Let B_r be the top-r sum on the opposite face. Its prefix bound A B_r/r<=1 holds because the global top-r sums dominate the face-specific sums. Also

    T <= B_t+(k-t)b* <= B_r+n b* <= r/A+n = T0.

Consequently

    G <= E T0/k - Lambda (T0-1)/(k-1).

Here T0>1. To show G<=1 it suffices to prove

    Lambda >= L_r(z,d,n)
           = (r+n-1)/(r+n) * [z+(n d+z)/(n-1+r/A)].       (1)

Indeed this is (k-1)(E T0-k)/(k(T0-1)), expanded using E=A+z. This target is nonnegative and affine in z. It remains to compare it to the two explicit square-root lower bounds for Lambda from Section 2.

## 4. Rank three is the worst scalar target

For fixed n,d,z in their ranges, the expression (1) is nonincreasing in real r>=3. Let k=r+n, w=k-1, m=n-1, c=-1+md; then n-1+r/A=(k+c)/A. Differentiate (1) in k. After multiplication by k^2(k+c)^2>0 the derivative is

    z(k+c)^2 + A(nd+z)(-k^2+2k+c).

As z<=n, A(nd+z)>=A^2 z. Also w>=m+3 and

    k^2-2k-c = w^2-md > 0.

It is enough that A^2(w^2-md)>=(w+md)^2. The difference is

    d[2w^2-m-2wm] + d^2[w^2-2m-m^2] - m d^3.

The first bracket is nonnegative since w>=m+3; the second bracket minus md is at least

    (m+3)^2-m^2-(2+5/4)m = (11/4)m+9 > 0.

Therefore the derivative is nonpositive (including z=0), so L_r<=L_3 for every integer r>=3. This reduction does not use a bounded-rank approximation.

## 5. All remaining orders: explicit quartic positivity

For n=1..5 define

    f_1(z)=sqrt(z(z+2A-1)),
    f_2(z)=sqrt(n/(n+2)*(A+z)*(A+z-1)).

Both are concave in z>=0: sqrt(x(x+h)) has second derivative -h^2/[4(x(x+h))^(3/2)] on x>0 and extends continuously and concavely at zero. Thus f_i-L_3 is concave. It is enough to find a breakpoint z=q_n d in [0,n] such that f_2>=L_3 at 0 and q_n d, and f_1>=L_3 at q_n d and n. Use

    q_1=7/24, q_2=1/2, q_3=q_4=q_5=3/4.

For all d in [0,5/4], these breakpoints belong to [0,n]. Both sides of the endpoint inequalities are nonnegative, so squaring is valid. Write k=n+3, H=3+(n-1)A. For each of the four endpoints use the polynomial

    P(d)= k^2 H^2 f_i(z)^2 -(k-1)^2 [z H + A(nd+z)]^2.

This is a rational polynomial of degree at most four after the specified substitution for z. We certify its nonnegativity on the whole closed interval by computing the coefficients of

    (1+x)^4 P((5/4)x/(1+x)).

All are nonnegative; the following are the exact primitive integer coefficient lists in ascending degree (clear positive denominators and divide by the positive gcd). The columns correspond to (f_2,0), (f_2,q_n d), (f_1,q_n d), (f_1,n), in that order.

| n | left endpoint | left breakpoint | right breakpoint | right endpoint |
|---|---|---|---|---|
| 1 | (0,1024,4112,4552,1089) | (0,761856,2866688,2480608,15401) | (0,172032,792576,746656,5987) | (4096,21504,35136,20144,1791) |
| 2 | (0,5120,22912,29844,9477) | (0,10240,42496,44232,4251) | (0,10240,48384,52488,3069) | (512,2752,4918,3273,495) |
| 3 | (0,768,3632,5112,1863) | (0,21504,93056,104016,13599) | (0,3072,14848,17808,2547) | (3072,16896,31808,23136,4527) |
| 4 | (0,12544,61312,90292,35649) | (0,351232,1603936,2008576,467997) | (0,150528,719104,863424,104973) | (6272,35168,68522,52753,11877) |
| 5 | (0,200704,1002512,1520712,632529) | (0,802816,3793664,5078880,1483407) | (0,2408448,11355904,13450464,1223883) | (802816,4573184,9131456,7308624,1794411) |

The map x>=0 covers d in [0,5/4); the endpoint follows by polynomial continuity. The accompanying [exact standard-library checker](../sims/check_dominant_bipartite_agent35.py) constructs every polynomial directly using rational arithmetic and the binomial theorem and reproduces all 20 coefficient lists. It is a finite coefficient certificate, not a sampling-based test. By concavity these certify max(f_1,f_2)>=L_3 throughout z in [0,n], for all d in [0,5/4]. By Section 4, Lambda>=L_r, and Section 3 gives G<=1.

This proves the aggregate inequality at every order, for all r>=3 satisfying the local dominance condition. For each mixed face select a smaller side meeting the condition. Apply Agent40's exact group decomposition on that face, so beta>=2M pays every group; faces with one or two vertices on the smaller side were already proved in the pinned K2,q manuscript. Unmixed faces have positive signed-density terms. Necessity follows as before by taking balanced prefix face coordinates to zero. The exact threshold theorem follows, including equality.

## 6. Scope and reproducibility

Local replay: PASS 20 exact degree-four positivity certificates; n>=6 analytic. Independent review and scoped external priority not established. The exact K3,q family here allows a heterogeneous triple with a_2+a_3<=5a_1/4; it does not claim arbitrary K3,q. The unbounded-rank family is genuinely heterogeneous, but the general M conjecture is still open; in particular the rank-five obstruction to unrestricted one-sided grouping in the pairwise-deletion manuscript remains valid outside the dominance condition. No new original-problem count.
