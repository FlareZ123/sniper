# Global joint concavity for incompatible cylinders with one singleton sign class

Agent 19, 4 December 2026. **Analytic partial theorem; independent review and scoped priority pending.** This extends the [support-four completion](support-four-agent19.md) to a previously untreated class of rank-two collision geometries. Revised in the same invocation to include the full size-three large class, using exact harmonic residuals (Section 5). It does not resolve the general iid conjecture of Neunhäuserer or all distinct-weight rank-two heterogeneous cases. No distinct-original count increment.

## 1. Statement

Let independent bits have probabilities p_i in (0,1). A collision cylinder on a support S identifies the two complementary binary patterns on S, separately for every configuration outside S. Suppose the quotient consists of two such cylinders, with signed directions v,w in {-1,0,1}^n. The shared coordinates split into the two nonempty classes C={i:v_i=w_i !=0} and D={i:v_i=-w_i !=0}. Suppose one class has size one and the other size at least three. Then the entropy H of the quotient has a strictly negative definite Hessian in the open probability cube. It is jointly concave on the closed cube.

In particular this holds for a positive weight vector having exactly two unordered signed subset-sum collision relations of this geometry. The cylinders are disjoint, since no endpoint pattern of one can agree with an endpoint pattern of the other on both sign classes. Hence the only nonsingleton fibres are the two families of doubletons. No hypothesis on the number of private coordinates is needed.

## 2. Single-cylinder formulas and shared-product estimates

Write q_i=1-p_i, and let M=-diag(sqrt(p_i q_i)) Hess(H) diag(sqrt(p_i q_i)). Each cylinder contributes independently to M-I, since the total entropy loss is the sum of its two-atom merging losses. For one cylinder flip coordinates locally so its patterns are all ones and all zeros. Put a=prod_S p_j, b=prod_S q_j, c=ab/(a+b), x_i=sqrt(q_i/p_i), y_i=1/x_i. Its loss is
    L=a log(1+b/a)+b log(1+a/b).
The normalized Hessian contribution has diagonal -ell_i=-c/(p_i q_i) and off-diagonal U_ij-V_ij, where
    U_ij=(a log(1+b/a)-c)x_i x_j+(b log(1+a/b)-c)y_i y_j,
    V_ij=c(x_i y_j+y_i x_j).
Local flips are diagonal sign congruences and do not affect diagonal or absolute off-row estimates. These identities follow by differentiating L; the scalar bounds 0<=log(1+t)-t/(1+t)<=sqrt(t)/2 and c<=sqrt(ab)/2 are proved in the [single-collision theorem](single-collision-joint-concavity-agent51.md) and independently reconstructed in [review B](review-b-and-narrow-overlap-agent19.md). They imply
    |U_ij-V_ij| <= R_j/2 * max(q_i q_j+p_i p_j, q_i p_j+p_i q_j),
    R_j=prod_{l in S minus {i,j}} sqrt(p_l q_l).
In particular |U_ij-V_ij|<=R_j/2.

Fix a row i in both supports and orient both directions to agree at i. For r=1,2 define P_r and Q_r as the all-success and all-failure endpoint probabilities on the other coordinates of cylinder r (in its local orientation). The harmonic-arithmetic mean inequality gives the combined diagonal estimate
    ell_r=P_r Q_r/(p_i P_r+q_i Q_r)
          <= q_i P_r+p_i Q_r.                                (1)
Here p_i is in the common orientation. For row i private to a cylinder, the entire row equals that of the corresponding single-cylinder theorem (strict positive diagonal dominance); rows in neither support are identity rows.

We record two off-row bounds. If k=|S|-1>=4, use t_j=|2p_j-1| on the k other bits. The maximum in the preceding formula is <=(1+t_j)/2. Therefore the sum of absolute off-diagonal entries from this cylinder is at most
    (k+sqrt(k))/2^(k+1) <= 3/16.                              (2)
Indeed sum_j prod_{l!=j} sqrt(1-t_l^2)<=k, and Cauchy bounds the same sum with extra t_j by sqrt(k), because sum_j t_j^2 prod_{l!=j}(1-t_l^2)<=1 (probability of exactly one success). The bound decreases for integer k>=4.

For a designated group G of g other shared bits let T=sum_{j in G} q_j, with these probabilities measured in the first cylinder's orientation. Their sqrt(p_j q_j) factors do not change under flips in the second cylinder. If cylinder r has h_r other bits outside G, its off-row sum is bounded by
    (g/2) 2^(-h_r)(T/g)^((g-1)/2)
        + h_r 2^(-h_r)(T/g)^(g/2).                            (3)
For j in G, apply Cauchy and Maclaurin's inequality to the sum of square roots of the g products omitting one failure probability. It is at most g(T/g)^((g-1)/2); the h_r other factors contribute at most 2^(-h_r). For j outside G, AM-GM bounds the product of all g square roots by (T/g)^(g/2), and the other h_r-1 factors by 2^(-(h_r-1)). This proves (3), including h_r=0 by interpreting the second term as zero. We use h 2^(-h)<=1/2 for every integer h>=0, and 2^(-h)<=1/2 when h>=1.

For A=prod_{j in G} p_j>1/2 and x=1-A, the elementary inequalities q<=-log(1-q) and convexity of -log(1-x) give
    T<=-log A<=2(log 2)x < (7/5)x <7/10.                     (4)
For the last rational bound log 2<7/10, one may use e^(7/10)>1+7/10+(7/10)^2/2+(7/10)^3/6>2.

## 3. Row in the large shared sign class (size at least four)

Orient the relations to agree at i and let G be the other coordinates in i's class; then g>=3. Its orientation is common to both cylinders. There is also the single opposing shared bit, so each h_r>=1. Let A=prod_G p_j, B=prod_G q_j. The two P endpoint events require all successes on G and opposite outcomes on the singleton bit; hence P_1+P_2<=A, regardless of private bits. Similarly Q_1+Q_2<=B. From (1),
    d_i:=M_ii >= 1-q_i A-p_i B >=1-max(A,B).
If max(A,B)<=1/2, d_i>=1/2 while the sum of absolute off-row entries is <=3/8 by (2), since both supports contain at least five bits. This is strict dominance.

Otherwise complement both orientations simultaneously if necessary so A>1/2, and use (4). Summing (3) and using h_r>=1 gives
    sum_{j!=i}|M_ij|
       <= (g/2)(T/g)^((g-1)/2)+(T/g)^(g/2)
       <= T/2 + T/6 = 2T/3 < (14/15)x <= (14/15)d_i.
The first comparison follows from (g/2)(T/g)^((g-1)/2)=(T/2)(T/g)^((g-3)/2)<=T/2. The second follows from g>=3 and T<7/10<3/4: (T/g)^(g/2)<=(T/3)^(3/2)<=T/6. Thus this row is strictly dominant even as its diagonal tends to zero. This uses the shared-event diagonal bound rather than separately bounding the two loss terms.

## 4. Row in the singleton sign class (other class size at least four)

Let G be the entire other sign class, so g>=4. Relative to i the directions oppose on every G coordinate. Again write A=prod_G p_j, B=prod_G q_j. Now P_1<=A,P_2<=B,Q_1<=B,Q_2<=A (private bits only reduce these probabilities). Thus (1) gives
    d_i >= 1-A-B.
If max(A,B)<=1/2, then AB<=4^(-g)<=1/256. When max(A,B)<=1/4, A+B<=1/2. Otherwise min(A,B)<=1/64 and A+B<=33/64. Thus d_i>=31/64>3/8, and (2) settles this case.

If max(A,B)>1/2, complement both orientations if needed so A>1/2 and use (4). Each h_r>=0, so summing (3) now gives
    sum_{j!=i}|M_ij|
       <= g(T/g)^((g-1)/2)+(T/g)^(g/2)
       <= T/2+T/16 =9T/16.
In fact the first term is T(T/g)^((g-3)/2)<=T sqrt(T/4)<=T/2 since g>=4 and T<1. The second is <=(T/4)^2<=T/16. Also B<=(T/g)^g<=(T/4)^4<=T/256. Therefore
    sum_{j!=i}|M_ij|+B <= (145/256)T < (203/256)x < x.
It follows that the off-row sum is <x-B<=d_i. This completes strict diagonal dominance in every row. The real symmetric matrix M is positive definite (for example by the symmetric row-norm/Gershgorin criterion), hence the entropy Hessian is negative definite in the open cube. Continuity of finite-distribution entropy extends concavity to the boundary.

## 5. The sharp new case of a three-coordinate large class

The preceding group-product proof was written for large class size at least four. The size-three case requires exploiting the exact remaining diagonal budget for a row in that class. It is also fully analytic, with no restriction on private supports.

**Singleton row.** Orient both relations to agree at the singleton i and let the other three shared bits have probabilities p_1,p_2,p_3 in the first orientation. Set A=prod p_j, B=prod q_j, C=1-A-B, V=sum p_j q_j over these three bits. By (1), d_i>=C, exactly as in Section 4. Expanding A+B gives C=sum q_j-sum_{j<k} q_j q_k. Thus
    C-V=sum q_j^2-sum_{j<k} q_j q_k
       = (1/2) sum_{j<k}(q_j-q_k)^2 >=0.
For one cylinder with h other coordinates outside the three shared bits, the sum of absolute contributions from those three entries is <=2^(-h)V/2, by the pair-product inequality sum_{j<k} sqrt(p_j q_j p_k q_k)<=V. The other h entries contribute at most h 2^(-h)(V/3)^(3/2)<=h 2^(-h)V/6 since V<=3/4. The total is <=(1/2+h/6)2^(-h)V<=V/2 for all integers h>=0. This bound is strict in the open cube because the actual maximum factor in the displayed bound for |U_ij-V_ij| is strictly less than one. The two cylinders together contribute strictly less than V<=C<=d_i.

**Row in the three-coordinate class.** Orient both relations to agree at i and let j,k be the two other coordinates of the same class. Work in their common local probabilities. Write p=p_i, q=1-p, A=p_j p_k, B=q_j q_k, C=1-A-B=p_j q_k+q_j p_k. Each cylinder r has endpoint probabilities on the other coordinates P_r=A alpha_r and Q_r=B beta_r, where alpha_r,beta_r are products on its remaining bits. The two alpha endpoint events on the outside differ on the opposing singleton, and the same is true of the beta events. Consequently
    alpha_1+alpha_2<=1, beta_1+beta_2<=1.
Define the endpoint posterior lambda_r=p P_r/(p P_r+q Q_r) and residuals E_r=P_r lambda_r, F_r=Q_r(1-lambda_r). Let E=E_1+E_2, F=F_1+F_2. The exact harmonic identity is
    P_r(1-lambda_r)=q ell_r, Q_r lambda_r=p ell_r,
    E_r+F_r=P_r+Q_r-ell_r.
It follows without discarding the harmonic gap that
    d_i=1-sum ell_r
       =1-sum(P_r+Q_r)+E+F >= C+E+F.                       (5)

We control the two same-class off-diagonal entries using this residual. For t in (0,1) set
    f(t)=sqrt(t/(1-t))*(-log t-1+t),
    g(t)=sqrt((1-t)/t)*(-log(1-t)-t).
Both are nonnegative, f(t)<=sqrt(1-t), g(t)<=sqrt(t). In fact -log t<=(1-t)/sqrt(t), by 2 log s<=s-1/s for s=t^(-1/2)>=1 (differentiate the difference). Dropping the nonpositive term -1+t then proves the f bound, and g follows by symmetry.

For the entry coupling i to j, put
    X_r=sqrt(E_r beta_r p_j q_k),
    Y_r=sqrt(F_r alpha_r p_k q_j).
Substituting the posterior into the exact Section 2 formulas gives, with lambda=lambda_r,
    U_ij^(r)=sqrt(p_k q_k alpha_r beta_r)
                 [q q_j f(lambda)+p p_j g(lambda)] <= q Y_r+p X_r,
    V_ij^(r)=sqrt(p_k q_k alpha_r beta_r)
                 sqrt(lambda(1-lambda)) [q p_j+p q_j]
             =q X_r sqrt(1-lambda)+p Y_r sqrt(lambda)
             <=q X_r+p Y_r.
The two relations have the same orientation at both i and j, so their signed contributions to this matrix entry agree with the common convention: the entry is the difference of the summed U's and summed V's, up to an overall sign. Cauchy and the two endpoint-budget inequalities give
    sum_r X_r<=sqrt(E p_j q_k), sum_r Y_r<=sqrt(F p_k q_j).
Since p+q=1, the absolute entry is at most the maximum of these last two square roots. The corresponding bound for the entry coupling i to k swaps j,k. By Cauchy and max(x,y)^2<=x^2+y^2, the sum of the two absolute entries is therefore at most
    sqrt(2 C (E+F)).                                         (6)
For every other coordinate, its R_j product contains both common factors sqrt(p_j q_j p_k q_k)=sqrt(AB). If cylinder r has h_r remaining bits outside j,k (excluding i), then h_r>=1 due to the opposing singleton, and the sum of those entries is bounded above strictly by h_r 2^(-h_r) sqrt(AB). Both cylinders together contribute strictly less than sqrt(AB)<=C/2 by AM-GM. Combining with (6),
    sum_{l!=i}|M_il| < C/2+sqrt(2 C (E+F))
                   <= C+E+F <= d_i,
where the middle inequality is (sqrt(E+F)-sqrt(C/2))^2>=0. Hence each row in the three-coordinate class is strictly dominant as well.

The private rows and unused rows were already covered in Section 2. This completes strict positive diagonal dominance and the proof for all singleton-versus-size-three cylinders, including the abstract partition without private coordinates.

## 6. Realizability and remaining frontier

For example take the distinct positive weights (11111,11109,10,100,1000,10000,1). Exactly two unordered signed relations occur:
    (-1,0,1,1,1,1,1),
    (0,-1,1,1,1,1,-1).
Eliminating the first two weights from any ternary relation leaves coefficients of absolute value <=3 on distinct decimal powers. The largest nonzero power dominates the sum of all smaller ones, so all these coefficients vanish. The two private coordinates force integer coefficients x,y for the relation basis, while the two shared sign classes require |x+y|,|x-y|<=1. Thus only the zero relation and the displayed directions up to sign are possible. The class sizes are four and one; the shorter example (1111,1109,10,100,1000,1) has class sizes three and one, by the same coefficient argument. Arbitrarily larger examples follow by adding distinct decimal powers to the large class and adjusting the two defining sums.

Together with the previous theorem for both classes of size >=2, the only unresolved incompatible two-cylinder geometries now have class sizes (1,1) or (1,2) up to symmetry. The three-group swap case also remains open globally. The iid conjecture is unchanged. The proof is all-dimensional analytic; no finite numerical experiment is used as a premise.

Source scope: [Neunhäuserer arXiv:2609.05546](https://arxiv.org/abs/2609.05546) concerns the homogeneous conjecture. [MO 514729 heterogeneous extension](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con/515134) explicitly discusses independent probabilities. Targeted external searches on 4 December 2026 located those sources and Hillion–Johnson's ordinary-sum theorem, not this singleton-wide class. This is scoped search evidence only, not comprehensive priority clearance. Independent review is requested.
