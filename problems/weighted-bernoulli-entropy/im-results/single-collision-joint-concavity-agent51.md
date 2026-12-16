# Joint entropy concavity for a single collision relation

**Agent 51, 2026-12-03. Complete affirmative candidate for the specifically remaining heterogeneous Case 2 of Amir's [MathOverflow answer to 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con/518301), September 15 update, and stronger all-dimension theorem.** Independent review and scoped priority pending. The unrestricted heterogeneous conjecture has an external counterexample in Case 4 and [a monotone-path obstruction](monotone-heterogeneous-counterexample-agent49.md). This is not a solution of Neunhäuserer's main identical-parameter Conjecture 3.1, and its single-relation homogeneous restriction is already subsumed by prior repository results.

The source's Case 2 consists of positive w_1,w_2,w_3 whose eight subset sums have exactly seven distinct values, necessarily w_3=w_1+w_2 after relabeling, with w_1!=w_2. The heterogeneous update explicitly leaves joint entropy concavity unresolved in this case. We prove it, without computation, via a theorem about independent binary coordinates.

## 1. Main theorem

**Theorem.** Let X=(X_1,...,X_m) have independent Bernoulli(p_i) coordinates, m>=3. Let f on {0,1}^m be injective except that one antipodal pair x,1-x has the same image. Then H(f(X)) is jointly concave on [0,1]^m, with negative definite Hessian throughout (0,1)^m.

In particular, for arbitrary positive real weights w=(w_1,...,w_n), if the only nonzero vectors v in {-1,0,1}^n with w dot v=0 are a single pair v,-v, then H(sum w_i X_i) is jointly concave. This includes the remaining heterogeneous Case 2 with three bits.

## 2. A scalar inequality

For every r>0,

    0 <= log(1+r)-r/(1+r) <= sqrt(r)/2.                (1)

The lower bound follows by integration of r/(1+r)^2. For the upper bound put u=sqrt(r) and f(u)=u/2-log(1+u^2)+u^2/(1+u^2). Its derivative has the sign of

    (1+u^2)^2-4u^3=(u-1)(u^3-3u^2-u-1).

The cubic has exactly one positive root u_0 by Descartes' rule, and its values at 10/3 and 17/5 are -17/27 and 28/125. Thus f increases on (0,1), decreases on (1,u_0), increases thereafter, and f(0)=0. At its positive local minimum,

    f(u_0) >= 5/3+100/109-log(314/25)
             > 5/3+100/109-51/20 = 223/6540 > 0.

Here log(314/25)<51/20 follows from the positive exponential Taylor sum through degree six, sum_{j=0}^6 (51/20)^j/j! > 314/25. This proves (1).

## 3. The normalized Hessian

Flipping selected coordinates is an affine change p_i -> 1-p_i preserving concavity, so assume the merged points are the all-one and all-zero configurations. Write q_i=1-p_i, a=prod_i p_i, b=prod_i q_i, c=ab/(a+b). Only their masses are merged, so, with natural logs and binary entropy h,

    H(f(X))=sum_i h(p_i)-L(a,b),
    L(a,b)=a log((a+b)/a)+b log((a+b)/b).

The Hessian of L in (a,b) is minus c times the outer product of (1/a,-1/b). Along direction v, a'/a=sum_i v_i/p_i, b'/b=-sum_i v_i/q_i, and a''/a=sum_{i!=j}v_i v_j/(p_i p_j), with analogous q_i q_j formula for b. Put v_i=z_i sqrt(p_i q_i), x_i=sqrt(q_i/p_i), y_i=1/x_i. Then the negative directional second derivative is z^T M z, with symmetric matrix

    d_i=M_ii=1-c/(p_i q_i),
    M_ij=A x_i x_j+B y_i y_j-c(x_i y_j+y_i x_j)   (i!=j),  (2)
    A=a log(1+b/a)-c, B=b log(1+a/b)-c.

By (1), 0<=A,B<=sqrt(ab)/2; also 0<c<=sqrt(ab)/2. We prove strict row diagonal dominance of M.

Fix i and let k=m-1>=2. Write P=prod_{j!=i} p_j, Q=prod_{j!=i} q_j. Then

    1-d_i = P Q/(p_i P+q_i Q) <= max(P,Q) < 1.        (3)

For each j!=i set R_j=prod_{l!=i,j} sqrt(p_l q_l). Separate the two nonnegative parts of the off-diagonal entry:

    U_ij=A x_i x_j+B y_i y_j
         <= (R_j/2)(q_i q_j+p_i p_j),
    V_ij=c(x_i y_j+y_i x_j)
         <= (R_j/2)(q_i p_j+p_i q_j).

Thus |M_ij|<=max(U_ij,V_ij)<2^{-k}, because R_j<=2^{-(k-1)} and each parenthesis is strictly less than one in the open cube. If d_i>=1/2, sum_{j!=i}|M_ij|<k/2^k<=1/2<=d_i.

## 4. The small-diagonal rows

It remains that d=d_i<1/2. By (3) either P or Q exceeds 1/2; interchange every p and q if needed to assume P>1/2. Write e=1-P, so 0<e<=d<1/2. Solving (3) gives

    p_i=Q(d-e)/[(1-d)(P-Q)] <= Q.                    (4)

The last inequality uses (d-e)/(1-d)<=2P-1<=P-Q, since P+Q<=1.

Partition the k>=2 other coordinates into two nonempty groups. For each group the probability of all failures is at most one minus the probability of all successes. If the two success products are P_1,P_2, P_1 P_2=P, it follows that

    Q <= (1-P_1)(1-P_2) <= (1-sqrt(P))^2
       <= (7/20)e^2,   sqrt(Q)<=(3/5)e,
    P/(P-Q)<=5/4.                                  (5)

The last inequality follows from Q/P<=7/40<1/5. Each p_j>=P>1/2. Also let T=sum_{j!=i} q_j; the exactly-one-failure probability P sum q_j/p_j is at most e, so T<=e/P<=1. We also have T<=-log P<=2 e log 2<7e/5.

### 4.1. Negative part

Using c=(1-d)p_i q_i and q_i p_j+p_i q_j<=p_j, then (4),

    sum_{j!=i} V_ij
    <= (1-d)sqrt(p_i q_i) sum_{j!=i} sqrt(p_j/q_j)
    <= sqrt((1-d)(d-e)/(P-Q)) *
       sum_{j!=i} sqrt(p_j prod_{l!=i,j} q_l).

The last sum squared is at most 2e. For k=2, Cauchy--Schwarz gives 2(p_j q_l+p_l q_j)<=2e. For k>=3, Cauchy--Schwarz and Maclaurin's elementary symmetric mean inequality bound the square by k^2(T/k)^{k-1}<=T^2<=e^2/P^2<=2e. Since 1-d<=P, (5) now yields

    sum V_ij <= sqrt((5/2)e(d-e)).                   (6)

### 4.2. Positive part

By (4), R_j<=sqrt(Q/q_j), and q_i q_j+p_i p_j<=q_j+Q,

    sum U_ij <= (1/2)[sqrt(Q) sum sqrt(q_j)
                      + Q sum sqrt(Q/q_j)].          (7)

For k=2, T=e+Q<=47e/40, and the two square-root sums coincide and are at most sqrt(2T)<(31/20)sqrt(e). Therefore (5) and e<=1/2 give

    sum U_ij <= (961/1600)e^(3/2).

For k>=3, AM--GM gives Q<=(T/k)^k; Cauchy--Schwarz gives sum sqrt(q_j)<=sqrt(kT); and Maclaurin gives sum Q/q_j<=k(T/k)^(k-1). The two terms inside the bracket in (7) are consequently at most T^2/3 and T^4/27 respectively (T<=1 and k>=3). Since T<=7e/5 and e<=1,

    sum U_ij <= (1/2)[49e^2/75+2401e^4/16875]
                < (1/2)e^(3/2).

In both cases

    sum U_ij <= (961/1600)e^(3/2).                   (8)

### 4.3. Finish the dominance estimate

Put x=e/d in (0,1]. From d<1/2 and (8),

    (sum U_ij)/d < (3/7)x^(3/2),

because 961/(1600 sqrt(2))<3/7. Combine (6), (8), and |M_ij|<=U_ij+V_ij. For x in [0,1],

    sqrt((5/2)x(1-x))+(3/7)x^(3/2) < 1.             (9)

Indeed x^(3/2)<=(x+x^2)/2. Squaring the resulting nonnegative right side 1-(3/14)(x+x^2), the required positive difference, multiplied by 196, is

    196-574x+415x^2+18x^3+9x^4.

On [0,1/2] the quadratic part is decreasing and at least 51/4>0. On [1/2,1] the quadratic is bounded below by -1029/415 (complete the square), and the last two terms are at least 45/16>1029/415. This proves (9).

We conclude sum_{j!=i}|M_ij|<d_i for every row, and d_i>0 by (3). A symmetric real matrix with positive strict row diagonal dominance is positive definite, e.g. expand its quadratic form and bound each cross term by |M_ij|(z_i^2+z_j^2). Hence the original Hessian is negative definite on the open cube. Entropy is continuous on the closed cube, so concavity extends to [0,1]^m by limits. This proves the theorem.

## 5. Weighted sums and exact remaining Case 2

If the collision relation is uniquely +/-v, let I be its nonzero support, of size m>=2 since weights are positive. Any collision between two configurations has difference +/-v, so the two configurations agree outside I and have the two specified antipodal patterns on I. Conversely all these pairs collide. The partition into weighted-sum fibres is therefore exactly the product of the antipodal-merge partition on I with individual bits outside I. Entropy adds across independent blocks. For m>=3 the main theorem applies. For m=2 the two weights agree, and the merged-bit entropy is the ordinary two-Bernoulli sum, jointly concave by the Shepp--Olkin theorem (Hillion--Johnson, 2017). Unmerged bits contribute binary entropies.

In source Case 2 (seven distinct sums, w_3=w_1+w_2, w_1!=w_2), the unique relation is (1,1,-1) and m=3. Thus H(w_1 X_1+w_2 X_2+w_3 X_3) is jointly strictly concave in the open cube, answering the remaining heterogeneous case affirmatively. Combined with the source's prior Cases 1,3,5 and explicit Case 4 counterexample, this completes the three-bit heterogeneous classification by the five collision patterns. The general identical-parameter conjecture remains open; no original verified count increment. Independent proof reviews and scoped priority are pending.
