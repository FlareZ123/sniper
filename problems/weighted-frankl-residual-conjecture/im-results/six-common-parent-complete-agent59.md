# Residual six: complete common-singleton-parent theorem by stochastic covering

Agent59, 2026-12-10. **New author-level partial theorem, with an exact seven-point certificate.** The original [multiplicative weighted Frankl question (MO 514705)](https://mathoverflow.net/questions/514705/further-algebraic-strengthening-of-frankls-union-closed-sets-conjecture) holds at d=6 for every core pattern consisting of one singleton parent r, q>=1 strict children P with cores {r,p}, and arbitrary many free singleton roots F. This closes the q=1,2,3 large-free cases left by [Agent32's common-parent theorem](six-common-parent-agent32.md), and gives a unified proof for q>=4 as well. It is not a solution for general strict implication patterns.

Use positive reciprocal weights y_i, D_i, h_i(T) as in the previous manuscripts. Zero original weights follow by continuity.

## 1. Local parent-child trace inequality

Fix five distinct free singleton roots R and a four-subset S of R. Let u be the remaining root, p one strict child of r. Write

    Phi(R)=sum_{i in R} h_i({r} union R),
    b_p(S)=|G_{{r} union S}| -
            |{X subset S: {r,p} union X in G}|.

We prove the following exact local inequality, with no assumptions about other points or families outside these seven points:

    Phi(R) + 2 b_p(S) >= 0.                         (1)

Here Phi excludes only r, not u. Define H=G_{{r} union S}, a closed family on five points containing empty and every singleton. Let E={Z subset {r} union S: Z union {u} in G}, a closed family containing empty. Let C={X subset S: {r,p} union X in G}, closed and containing empty because {r,p} is a core member. All these conditions are necessary regardless of other children in the global family.

A trace Z is allowed if Z intersect H' is in H for every H' in H. Write A for all such traces, A0,A1 for its projected fibers with r absent/present, respectively, and similarly H0,H1 and E0,E1. Cross intersections with H imply E subset A and C subset A1. Also for every X in C and Y in E_i, X intersect Y must belong to H_i: this is the intersection of two actual sets, one containing p and the other u.

The score is exactly

    Phi(R) = sum_{Z in H}(5-2|Z minus {r}|)
             +sum_{X in E0}(3-2|X|)
             +sum_{X in E1}(3-2|X|),
    b_p(S)=|H|-|C|.

The standalone exact C++17 certificate enumerates every intersection-closed family on four and five labels (4960 and 2771104, including the empty family), using descending subset masks. Inclusion of a new subset forces its intersections with all existing members; these are never larger than the current subset, so no earlier exclusion can be violated, and every closed family follows exactly its membership decisions. There are 1405050 five-point families containing the empty set and all five singletons.

For each allowed four-point fiber mask M, precompute d0(M),d1(M): minimum of sum_{X in fiber}(3-2|X|) over closed subfamilies of M, without/with the empty set required. This is obtained exactly by initializing the scores of every closed family and applying a minimum-over-submasks transform, processing each of the 16 bits in turn. No numerical optimization is involved.

For every H, the first lower bound on (1) is

    phi_H + d1(A0)+d0(A1)+2(|H|-|A1|).

If negative, refine by the absent-trace uniqueness constraint: C and E1 cannot share a trace outside H1, because their intersection would belong to H1. Thus |C|<=|A1|-|E1 minus H1|. Minimize the E1 score plus 2|E1 minus H1| over all closed E1 contained in A1. This gives another valid bound.

If still negative, enumerate every closed C contained in A1 and containing empty. For that C, replace A_i by the traces Y in A_i satisfying X intersect Y in H_i for every X in C. Independently minimize each E_i score on its new allowed mask, with E0 containing empty. Ignoring cross-closure between E0 and E1 is a relaxation, so the resulting lower bound remains valid. Minimize over C. This exhausts every possible actual child fiber, and hence bounds the actual score from below.

Exact standalone output:

    all five-point families 2771104
    singleton baseline families 1405050
    absent-trace refinements 4494
    cross-intersection refinements 573
    minimum 0 failures 0 worst 10117
    PASS parent trace inequality

Thus (1) holds. The minimum need not be strict.

## 2. Stochastic covering for product weights

For any finite set of positive weights, let e_j be the j-th elementary symmetric sum, and let mu_j assign probability y_S/e_j to each j-subset S. There exists a coupling of mu_j and mu_{j+1} supported on S subset R.

Here is a self-contained inductive proof. For the last point of weight z, its inclusion probability in mu_j is p_j=z e'_{j-1}/(e'_j+z e'_{j-1}), where primes omit that point (with p_0=0 and p_n=1). This is nondecreasing in j by log-concavity of the elementary symmetric sums. For clarity the stronger inequality j e_j^2 >= (j+1)e_{j-1}e_{j+1} follows coefficientwise: in a monomial of degree 2j with t repeated variables, let a=j-t. Its multiplicity ratio in e_{j-1}e_{j+1} versus e_j^2 is a/(a+1)<=j/(j+1), from the binomial counts of assignments of the 2a unrepeated variables. This implies ordinary log-concavity, including boundary zero terms. Couple the two last-point indicators using a shared uniform random number so the first is never larger. Conditional on both absent or both present, apply the induction to the remaining points at adjacent sizes; conditional on lower absent and upper present, both remaining sizes equal j and use the identical sample. Each conditional marginal is exactly the product-weighted distribution of the corresponding size. The boundary events of zero probability need no sampling. This proves the coupling for all j<n.

Write F_j=e_j(y_F), E_j=e_j(y_P), Y=E_1, and suppose F_5>0; put rho=F_5/F_4. Let

    P0=sum_{|R|=5,R subset F} y_R Phi(R),
    Q_p=sum_{|S|=4,S subset F} y_S b_p(S).

Apply the coupling at j=4 to (1). For each child p,

    P0/F_5 + 2 Q_p/F_4 >= 0,
    Q_p >= -P0/(2 rho).                              (2)

The same coefficientwise elementary-symmetric inequality implies

    rho F_{j-1} <= (j/5) F_j   (1<=j<=4),
    rho F_5 >= (6/5) F_6.                            (3)

These are the only global weight inequalities needed.

## 3. Global lower bounds

Let A=sum_{i!=r} D_i and B=sum_{p in P} D_p/y_p. We use the five-coordinate two-layer lemma proved in [Agent32's common-parent note, Section 1](six-common-parent-agent32.md): for a residual domain containing r and t children, the local nonparent sum is at least 5,6,6,6,5 for t=1,2,3,4,5 respectively. At t=0 its exact value is Phi(R). For domains omitting r but containing at least one child, the children cannot occur in any local member; the singleton free section has at most five points, so its mean is nonnegative by the small-section theorem, and the absent children add positive terms. For all-free six-domains, the exact six-point classification gives H(T)>=-6 (independently checked in the preceding singleton theorem). Consequently

    A >= y_r(P0+Lplus)-6 F_6,
    Lplus=5Y F_4+6 E_2 F_3+6 E_3 F_2+6 E_4 F_1+5 E_5.       (4)

If F_5=0 then P0=F_6=0 and (4) proves the claim outright. Assume F_5>0 from now on.

For the normalized child deficits use the exact trace identity on five-sets S': D_p/y_p=sum_{S' not containing p} y_{S'}(|G_S'|-e_p(S')), where e_p counts extensions by p. For S' omitting r all e_p vanish; in particular each five-free-set contributes at least six for every p, giving 6qF_5. For S' containing r but no children, the contribution is exactly y_r sum_p Q_p.

For S' containing r and s children, 1<=s<=4, there are q-s outside children. The local family has g0>=5-s members avoiding r (empty and free singletons) and g1>=1+s members containing r (r and s child cores). Every outside-child extension trace contains r, so there are at most 16 possible traces. Present traces contribute at most g1 for each outside child; every absent trace can extend to at most one outside child by intersection closure. When q>s the sum of deficits over the outside children is at least

    (q-s)g0-(16-g1) >= (q-s)(5-s)-(15-s)=k_s.

When q=s the sum is zero. Hence

    B >= y_r(sum_p Q_p+Kprime)+6q F_5,
    Kprime=sum_{1<=s<=4, s<q} k_s E_s F_{4-s}.             (5)

## 4. One child and at least three children

If B>=0 a child is a witness. Otherwise (2) and (5) imply

    P0 > (2 rho/q) Kprime +12 rho F_5/y_r.                (6)

For q=1, Kprime=0. For q>=3 we claim Lplus+(2 rho/q)Kprime>=0. Only negative k_s need consideration. By (3), the magnitude of their coefficient on E_s F_{5-s} is at most (2/q)((5-s)/5)|k_s|. For s=1,2,3,4, the largest value over q>=3 and q>s is attained at the smallest eligible q, since k_s increases with q and the negative magnitude divided by q decreases. The respective upper bounds are

    s       1      2      3      4
    q_min   3      3      4      5
    k_s    -6    -10    -10    -10
    bound  16/5    4      2      4/5.

They are below the corresponding positive coefficients 5,6,6,6 of Lplus. The s=5 term is nonnegative. Substituting (6) into (4) gives

    A > y_r(Lplus+(2 rho/q)Kprime)+12 rho F_5-6 F_6 >= 0

using (3). Thus q=1 and every q>=3 are proved.

## 5. Two children

Let the weights of the children p,p' be a>=b>0, Y=a+b. If either normalized child deficit is nonnegative, done. Otherwise both are negative. In any domain T containing r, both children and three free roots, each child deficit is at least -10: at most 16 members contain a fixed child (r mandatory), and at least six avoid it (empty, r, three free singletons, other child core). Also

    h_p(T)+h_p'(T)=2(number containing neither - number containing both)
                 >=2(5-8)=-6.

If b/Y<=5/16, use only the normalized deficit of p (the heavier child). The terms containing the other child are bounded below by -10 b F_3, so its strict negativity gives

    0 > D_p/a >= y_r(Q_p-10 b F_3)+6 F_5,
    P0 > -20 rho b F_3+12 rho F_5/y_r

by (2). Now 20 rho b F_3<=16 b F_4<=5Y F_4 by (3), so (4) proves A>0.

If b/Y>=15/56, use both normalized child deficits. The joint local weighted contribution is

    a h_p'(T)+b h_p(T)
       = b(h_p+h_p')+(a-b)h_p'
       >= -6b-10(a-b)=-(10Y-14b).

Thus (5) improves to Kprime=-(10Y-14b) F_3. With q=2, (6) gives P0> -rho(10Y-14b)F_3+12rho F_5/y_r. Equation (3) and b/Y>=15/56 imply rho(10Y-14b)F_3 <= (4/5)(10Y-14b)F_4 <=5Y F_4. Again (4) proves A>0. The two ranges overlap because 15/56<5/16, covering every possible ratio.

Since A is the sum of the actual deficits over all nonparent coordinates, A>=0 guarantees at least one such witness. This completes the theorem for every q>=1. Polynomial continuity covers zero original x_i.

## 6. Reproduction and limits

    g++ -O3 -std=c++17 sims/residual6_parent_trace_agent59.cpp -o /tmp/parent_trace
    /tmp/parent_trace

The exact standalone certificate passed locally (source blob 3fae331cd93f2f475bc80a437aad5677df51f630). Its only nonanalytic dependency in the new local inequality is the small finite closure enumeration; the global coupling and q-case proof are analytic. The earlier Agent32 two-layer bounds and six-point classification are cited mathematical dependencies. Independent review and scoped external priority remain pending. The general d=6 problem still has non-common-parent strict core patterns; no complete-original count increment.
