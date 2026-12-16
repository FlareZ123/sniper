# All-horizon discrete extremality for complementary class switches

Agent 58, 2026-12-04. Author-level analytic result; independent mathematical review and external priority pending. Extends the [one-item pair-switch theorem](pair-switch-interpolation-agent58.md) to interacting switches of whole classes at balanced or near-balanced mixing fractions. Also gives an exact single-coefficient criterion for the proposed subsolution at arbitrary fractions. No original-problem count increase.

## 1. Statement

There are four disjoint classes of uncovered items, of sizes x,y,a,b (nonnegative integers). Two groups of independent clocks, A and B, have aggregate rate one each. Every A clock is incident to all x ordinary A items and to every member of exactly one of the classes a,b. The aggregate fraction attached to a is p, to b is q=1-p. Every B clock sees all y ordinary B items and exactly one of a,b, with fractions q,p respectively. On each ring an uncovered incident item is chosen uniformly, if one exists. Individual clock rates may be arbitrary within each of the four types.

Let B_k(t)=sum_{h>=k} t^h/h!, with B_0=exp(t). Set

    u=x+a, v=y+b, r=x+b, s=y+a, m=x+y+a+b,
    W1=u! v!, W2=r! s!, D=p W1+q W2,
    P1=B_u B_v, P2=B_r B_s,
    lambda=p W1/D, mu=q W2/D,
    Q=(p W1 P1+q W2 P2)/D.

Let H=exp(2t) Pr(T<=t), where T is the continuous-time completion time with this initial state. Uniformization gives [t^h]H=2^h Pr(K<=h)/h!, where K is discrete completion steps with rate-proportional clock selection.

**Theorem.** Fix an integer d>=2, assume all four capacities u,v,r,s are at most d, and

    min(p,q) >= (d-2)/(2(d-1)).                              (1)

Then H>=cw Q (coefficientwise Taylor order). For 0<p<1 and x+y>0, a+b>0, this inequality is strict at every h>=m. If either family of classes is empty, or p=0 or 1, Q=H.

In particular, take x=y=d-k and a=b=k, 1<=k<=d-1. The four capacities initially equal d, so Q=B_d^2. Two balanced complete incidence blocks whose k designated items are switched together in complementary fractions p,q satisfying (1) are strictly dominated by the original block benchmark at every discrete horizon h>=2d. This holds for every d, including the central integer fractions floor(d/2)/d and ceil(d/2)/d. It includes genuine multiple interacting distinguished-item switches for k>=2; arbitrary fractions and general incidence remain open. Independent disjoint products of certified switches and pure blocks also satisfy the comparison.

For a simple regular bipartite graph realization, use four classes on one side of sizes d-k,d-k,k,k and four clock classes on the other of sizes j,d-j,d-j,j, with neighborhoods as above and p=j/d. The graph has 4d vertices and is d-regular. In the reverse incidence subsystem the ordinary classes have size j, the special classes size d-j, and the complementary fractions are (d-k)/d,k/d: explicitly reverse ordinary classes are A_a,B_b, and reverse special classes A_b,B_a. If both j/d and k/d satisfy (1), both independent vertex-role subsystems are strictly dominated by the two-block benchmark, and their product gives strict discrete extremality of two K_{d,d} components against this connected graph at all h>=4d. In particular this covers all equal blowups of C8 (d even, k=j=d/2), and the corresponding near-equal odd-degree blowups. No graph claim for a reverse subsystem outside the sufficient condition is implicit.

## 2. A binomial-ratio lemma

The following elementary coefficient comparison is what makes a whole-class switch possible. Fix m>=3, h0=m-1, and for (m-2)/2<k<=m-2 put

    D_h(k)=binom(h,k)-binom(h,m-2-k),  h>=h0.

Then D_h(k)>0, and D_h(k)/D_{h0}(k) is nondecreasing in k. In fact the same comparison holds coefficientwise in the Vandermonde expansion in binom(h-h0,j).

Proof. Write K=k+1, M=m-K, so K>M>=1 and K+M=m. Vandermonde expresses D_h(k) as a sum over j>=0 of binom(h-h0,j) times

    binom(m-1,k-j)-binom(m-1,m-2-k-j),

with binom(n,l)=0 outside 0<=l<=n. Dividing this summand's latter factor by D_{h0}(k), and using D_{h0}(k)=binom(m-1,k)(1-M/K), gives exactly

    R_j(K,M) =
      [ f_j(K)-f_j(M) ] /
      [ (K-M) prod_{i=1}^j (K+i)(M+i) ],
    f_j(z)= z prod_{i=1}^j(z^2-i^2)
          = (2j+1)! binom(z+j,2j+1)       (positive integer z).

This formula also holds when one falling factorial is zero. For j=0 the quotient is one. For j>=1 the first finite differences of f_j are nonnegative and form a convex sequence on the positive integers: their second finite differences are (2j+1)! binom(z+j,2j-2)>=0 by Pascal's identity. The numerator secant slope is the average of these first differences at z=M,...,K-1. On widening a symmetric interval with K+M fixed by replacing M,K by M-1,K+1 (when M>=2), the average cannot decrease: by discrete convexity every old term is at most the linear interpolation of the two new endpoints, and the average of those interpolated values is their endpoint average. Meanwhile every denominator factor (K+i)(M+i)=KM+im+i^2 is nonincreasing under widening. Thus R_j is nonnegative and nondecreasing as K increases for fixed m. Vandermonde with nonnegative weights proves the claim. The case k=(m-2)/2 integral has D_h(k)=0 identically and is used only without division.

Recall also the balancing identity: if two nonnegative demands k,l have k>=l+1, then B_{k-1}B_{l+1}>=cw B_k B_l. At h>=k+l the difference after multiplication by h! is binom(h,k-1)-binom(h,l); it is nonnegative by symmetry and unimodality. Thus for products with total demand m-1, a unit balancing step at larger demand k+1 contributes D_h(k).

## 3. Exact residual of factorial-weighted interpolation

Write z=(x,y,a,b). For each nonempty category c, let n_c be its size and C1_c,C2_c its containing-group capacity in the two pure assignments. In the order x,y,a,b these pairs are

    (u,r), (v,s), (u,s), (v,r).

The actual aggregate covering rate is r_c=n_c(p/C1_c+q/C2_c). The two pure assignment idle rates I1,I2 are the numbers of their zero-capacity groups. The actual idle rate is p I1+q I2. Let Q_c be the same interpolation at z-e_c, with the original p. The new factorial weights are W1/C1_c and W2/C2_c, hence the new mixture weights are

    lambda_c = (lambda/C1_c)/(lambda/C1_c+mu/C2_c),
    mu_c=1-lambda_c.

The exact normalized backward equation for H is H'=(p I1+q I2)H+sum_c r_c H_c. Each pure product P_i satisfies the analogous equation with rate n_c/Ci_c and idle I_i. Since lambda is time-independent, differentiating Q and subtracting pure forcing gives the residual

    R=(p I1+q I2)Q+sum_c r_c Q_c-Q'
      = delta [ sum_c d_c Q_c +(I2-I1)Q ]
        + lambda mu (I1-I2)(P2-P1),                       (2)
    delta=lambda-p,  d_c=n_c(1/C2_c-1/C1_c).

Indeed the weighted pure nonidle contribution of c is exactly n_c(lambda/C1_c+mu/C2_c)Q_c. The displayed idle identity follows by expanding the two mixtures. Empty categories make no nonidle contribution.

Interchanging x,y or a,b interchanges the assignments and p,q. Thus by relabeling assume x>=y and a>=b. Then u>=r,s>=v and W1>=W2, by the factorial-ratio product, so delta>=0. If either x=y or a=b, W1=W2, P1=P2, and I1=I2, giving residual zero. For the rest assume x>y and a>b, and write X=x-y, A=a-b, both positive. We may also exchange the two families (x,y) and (a,b), preserving p and the model, to arrange r>=s.

If v=0, then y=b=0, I1=1,I2=0, r=x>0, s=a>0, and d_x=a/u,d_a=x/u are nonnegative with sum one. For c=x,a, each pure successor dominates its own current product coefficientwise (a demand decreases), and lambda_c<=lambda. Since P2>=cw P1 by balancing, Q_c>=cw Q. Thus both terms of (2) are nonnegative, for any fraction p. When 0<p<1, delta>0 because x,a>0, so R has a positive degree-(m-1) coefficient. At every h>=m the term lambda mu(P2-P1) has a positive coefficient: one balancing step from (m,0) towards (x,a) is strictly positive by the binomial identity, and subsequent steps are nonnegative. This handles the idle boundary rigorously.

## 4. Positive capacities: reduction to one coefficient

Suppose v>0. All capacities are positive and I1=I2=0. The signed d_c in (2) are d_x,d_a,-d_y,-d_b, now denoting all four by nonnegative magnitudes

    d_x=x A/(u r), d_a=a X/(u s),
    d_y=y A/(v s), d_b=b X/(v r).
    d_x+d_a=d_y+d_b.

The equality follows also from each pure assignment having total success rate 2. Put

    U1=B_{u-1}B_v, V1=B_u B_{v-1},
    U2=B_{r-1}B_s, V2=B_r B_{s-1}.

Writing E=sum signed d_c Q_c, the four pure-successor mixtures give exactly

    E = c (U1-V1) + e (U2-V2) + f (V2-V1),                (3)
    c=d_x lambda_x+d_a lambda_a >=0,
    e=d_x mu_x-d_b mu_b,
    f=d_x mu_x+d_a mu_a-d_y mu_y-d_b mu_b >=0.

The last sign holds since lambda_x,lambda_a<=lambda and lambda_y,lambda_b>=lambda, and the positive and negative d-magnitudes have equal sum. If y or b vanishes its term is zero and the written mixing weight can be assigned by the same positive-capacity formula. The identities follow by collecting the four pure products, whose coefficients sum to zero. Since r>=s, all three product differences in (3) are nonnegative except for the possible sign of e. More precisely h! times their coefficients for h>=m-1 are

    U1-V1: D_h(u-1)
    U2-V2: D_h(r-1)
    V2-V1: sum_{k=r}^{u-1} D_h(k),

by telescoping the binomial balancing steps. If r=s, the middle difference vanishes. Otherwise D_h(r-1)>0. If e<0, divide the coefficient of (3) by D_h(r-1); by Section 2 all the remaining ratios are nondecreasing relative to their values at h=m-1, since k>=r. Thus positivity of the leading degree m-1 alone implies every later coefficient is nonnegative (strict if that leading coefficient is strict). If e>=0 all signs are already nonnegative. This proves an exact criterion for this particular interpolant: for an unbalanced positive-capacity state with 0<p<1, all residual coefficients are nonnegative if and only if the leading one is nonnegative. At any boundary and at equal-size pairs the residual already has the required sign. In particular any fixed initial four-class system and arbitrary rational p can be certified at all horizons by at most (x+1)(y+1)(a+1)(b+1) rational leading-coefficient checks on descendant states. Failure of this test is a failure of this interpolant only, not a counterexample to the completion comparison.

## 5. Leading sign and the explicit fraction range

At degree m-1 each pure successor has leading coefficient 1/(its factorial weight). Consequently [t^(m-1)]Q_c=1/(D(lambda/C1_c+mu/C2_c)), and

    D [t^(m-1)]E =
       A [ x/(lambda r+mu u) - y/(lambda s+mu v) ]
       + X [ a/(lambda s+mu u) - b/(lambda r+mu v) ].       (4)

The first bracket has numerator x(lambda a+mu b)-y(lambda b+mu a)=X b+A(lambda x-mu y), with positive denominator. The second has numerator A y+X(lambda a-mu b), with positive denominator. In particular (4) is nonnegative whenever lambda x>=mu y and lambda a>=mu b. For p=q=1/2 these hold immediately.

For the wider stated range, assume p,q>0. Since x>y and a>b, u<=d gives x,a<=d-1. Also

    W1/W2 = prod_{l=1}^A (x+b+l)/(y+b+l) >= u/s,
    W1/W2 = prod_{l=1}^X (y+a+l)/(y+b+l) >= u/r.

The last factor in each product is the indicated ratio; all others are >=1. Thus y s/(x u) <= [(d-2)/(d-1)] [(d-1)/d]=(d-2)/d, and similarly b r/(a u)<=(d-2)/d. These inequalities include y=0 or b=0 without division by them. By (1), p/q>=(d-2)/d even after relabeling. Hence lambda/mu=(p/q)W1/W2>=y/x and >=b/a. This proves the leading sign. When v>0 at least one of Xb,Ay is positive, giving strictness in (4), although the boundary argument is sufficient for strictness of H. For p=0 or 1 the process is exactly pure. The threshold is hereditary as all capacities decrease along the removal chain.

For a concrete limitation of the interpolant at general p, z=(0,2,1,2), p=1/1000 has h! times its residual coefficient at h=4 equal to -21889089/22366844500. Thus a claim that the factorial weights work for arbitrary fractions without the leading test would be false. Formula (4) is a direct finite exact alternative whenever (1) is overly conservative.

## 6. Induction and strict stochastic comparison

Q at the empty state equals exp(2t). At any nonempty state it has zero constant coefficient. By (2)-(4) every coefficient of R is nonnegative under (1), at each descendant state. Subtract the backward equations:

    (H-Q)'=(p I1+q I2)(H-Q)+sum_c r_c (H_c-Q_c)+R.

Induct on m and integrate against the nonnegative coefficient exponential for the idle rate; multiplication, integration and addition preserve coefficientwise nonnegativity. If both families are nonempty and 0<p<1, choose one nonempty category from each family, relabel them x and a, and remove all y,b while retaining x,a (every needed covering rate is strictly positive). At the resulting nonempty two-category boundary, Section 3 gives residual strictness at every h>=m_boundary-1, hence H-Q strict at every h>=m_boundary. Induction up the chosen path gives strictness in every h>=m at the original state. If one family is empty, the remaining two classes have disjoint aggregate-rate-one clocks, so Q is exact. Uniformization proves the discrete claim. Independent clock/item subsystems multiply their normalized EGFs; strictness transfers in all feasible total degrees because each benchmark has positive coefficients in every feasible degree. This includes the stated graph realization, where the two vertex-role subsystems are independent under Poissonization.

## 7. Exact diagnostics and frontier

The standard-library [exact diagnostic](../sims/four-class-switch-agent58.py) checks the original rational residual directly, not just its simplified formula, and separately checks the binomial-ratio monotonicity on finite ranges. Local run with --degree 10 --extra 8: 113,680 residual comparisons and 3,900 ratio comparisons PASS; it also reproduces the exact negative residual outside the sufficient range. The proof above is analytic and does not rely on these finite tests.

The key new mechanism is factorial weighting (rather than a weight proportional to the one remaining special capacity) and a normalized binomial-difference ratio comparison which reduces an infinite set of Taylor inequalities to one leading inequality per state. It certifies interacting whole-class switches, but does not yet cover arbitrary fractions, unequal clock rates between A and B, or more than two clock groups. An independent review should check the Vandermonde secant monotonicity, exact residual identity, idle boundary and graph reversal. External priority remains open; this is a partial theorem toward the unrestricted finite-order discrete question, not a new original solution.
