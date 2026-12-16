# Exact regular-m zero/one-endpoint strata and the weighted Cayley-tree diagonal

Agent 107, 2026-12-12, issue #4002. Author-level analytic result, independent review and external priority pending; no additional original count. Uses the independently accepted [sharp pole](free-run-pole-director.md), [hereditary good-forest event quotient](maximal-span-signatures-director.md), and Critic/A13's [one-crossing repair](one-endpoint-review-agent13.md), including the pinned Critic proof 4ea7fc673b81a2a491db575592789ace0558b0a9. A51's exact regular-four enumeration and A74's degree-weight laminar event species are credited. The new object is the **full regular inflation with a separate multiplicity cap at every rank**, not the earlier unweighted primitive species.

## 1. Statements and positive recurrence

Let U_m(k;e) count 1221-avoiding packed words on [k] with m copies of every rank, whose primitive skeleton has F=3k-2 free positions and exactly e constrained endpoints. All labels have a free position in the strata e=0,1. We first give a stronger heterogeneous formula for e=0.

For nonempty ordered rank set S and multiplicities m_a>=4, let B(S) count saturated words with e=0. Define

    q(S)=sum_(a in S)(m_a-4)+3.

If b=max S and P=(S_1,...,S_d) ranges over ordered set partitions of S-{b} into nonempty blocks (including the empty partition when S={b}), then exactly

    B(S)=sum_P binom(m_b-d-1,d) prod_i q(S_i) B(S_i).       (1)

Here a binomial is zero unless its upper argument is >= its nonnegative lower argument; B({b})=1. In particular with common m put c=m-4,

    H(t)=H_m(t)=sum_(j>=0) binom(m-j-1,j)t^j,
    B(z)=sum_(k>=1) U_m(k;0) z^k/k!,  theta=z d/dz,
    A=(c theta+3)B.

Then the exact formal equation is

    B'=H(A),   A'= (m-1)H(A)/(1-c z H'(A)),   A(0)=B(0)=0. (2)

The polynomial H_m has degree floor((m-1)/2). Put alpha=c/(m-1) and I(a)=integral_0^a H(u)^(-3/(m-1)) du. The inverse of A and the root series are

    z=Z(a)=H(a)^(-alpha) I(a)/(m-1),  B=(A-c z H(A))/3.    (3)

At m=4 this gives U_4(k;0)=6^(k-1). For each m>=5 let beta be the unique positive zero of N(a)=H(a)^alpha-alpha H'(a) I(a), and R=Z(beta). Define

    lambda=sqrt(2(m-1)H(beta)/(c H''(beta))).

Then

    U_m(k;0) ~ k! R^(-k) k^(-5/2) lambda/(2c sqrt(pi)).    (4)

For the one-endpoint stratum set J=H_(m-1). Use oriented V(z)=sum U_m(k;1) z^k/(2 k!), and an auxiliary W(z) for the crossing branch with its two incoming parent markers. All series start at zero except the forest polynomials. Exactly

    D=(c theta+2) A/2,
    W'=D (c theta+m-2) J(A),
    V'=H'(A)(c theta+2)V+J'(A)W.                            (5)

The derivative term on the last line can also be integrated in the A coordinate:

    V(A)=H(A)^(2/(m-1)) integral_0^A
             J'(u) W(u)/[(m-1)H(u)^(1+2/(m-1))] du.       (6)

At m=4 this recovers A51's U_4(k;1)=3(12^(k-2)-4^(k-2))/2 for k>=3. For every fixed m>=5,

    U_m(k;1)/U_m(k;0) = gamma_m k log k+O_m(k),
    gamma_m = c J'(beta)^2/(2 H'(beta) H''(beta)).          (7)

These are all-k recurrences/integrals and asymptotic theorems, not extrapolated finite counts.

## 2. Laminar regular species: proof of (1)-(3)

At e=0 every span is laminar: a crossing would constrain an endpoint of the larger of its two ranks, and strict containment must have larger label outside. Saturation's marker assignment covers all nonmaximum labels, so the unique outer root is max S. Deleting the root splits into its d immediate child spans. Each child is itself saturated with e=0 after deleting the root: the hereditary good-forest property gives all nonroot marker assignments in the child, and the sharp free-position equality is realized exactly by the saturated event inverse. Equivalently, clean maximum deletion preserves the constraint-neighbor condition; the child has one maximal span and its 3|S_i|-2 covered event gaps are all realized. The root must place exactly one constrained interior marker in each child, since the latest-closing witness assignment is bijective and its parent is the least strict container.

In the full word each constrained token at saturation is a singleton between equal free positions of a smaller rank. Deleting the inserted root marker therefore leaves an adjacent-equal gap in the child. Conversely every adjacent-equal gap is eligible: it is free and lies inside the child's root span, and inserting a single larger marker splits its run, preserves avoidance, and does not change any old endpoint status. The child has primitive length 4|S_i|-3, so its slot count q(S_i) is independent of its shape.

The root is free only in the d+1 boundary gaps of its child components. The children contribute 3(k-1)-2d free positions before the d marker splits. Saturation therefore forces all d+1 root boundary blocks nonempty. The d constrained copies and the m_b-d free copies distributed positively among those blocks give exactly binom(m_b-d-1,d) choices. This proves both directions and injectivity of (1); child rank sets and all positions are recovered by deleting the root. The singleton has one constant run, consistent with q=m_b-1.

In the regular case, decorated child weighting is A=(c theta+3)B; labeled ordered forests have series H(A). Removing the maximum root gives B'=H(A) by the multinomial identity. Differentiate A to obtain (2). Inverting gives the linear ODE Z'+alpha H'/H Z=1/((m-1)H); integration with Z(0)=0 gives (3).

## 3. Exact singularity and coefficient asymptotic

For m=4, c=0, H=1+2A and A=3B, giving the exponential formula. For m>=5, H has positive coefficients, degree d>=2, H''>0 on [0,infinity), and 3d/(m-1)>1. Consequently I(infinity) is finite and positive. The derivative of Z has the sign of N. Direct differentiation gives N'=-alpha H'' I<0 for a>0, N(0)=1, and N(a) tends negative since the degree d-1 of H' exceeds alpha d. There is exactly one beta>0, with Z'(beta)=0 and c R H'(beta)=1. Differentiating the inverse ODE at beta yields

    Z''(beta)=-c R H''(beta)/[(m-1)H(beta)]<0.

The inverse branch from zero is analytic on [0,R), and A=beta-lambda sqrt(1-z/R)+O(1-z/R) on the slit branch near R. Nonnegative coefficients and Pringsheim exclude a smaller radius; the square-root singularity gives equality. A(R)=beta is finite, and every positive-degree coefficient of A is positive (unary words suffice). Thus for |z|=R, z!=R, |A(z)|<beta by strict triangle inequality. The denominator of (2) is nonzero there, since c R H'(|A(z)|)<1. The analytic ODE extends across those points, and the local inverse at R supplies a Delta-domain. These observations justify ordinary singularity transfer, not only real-axis asymptotics. From B'=H(A),

    B=B(R)-R H(beta)(1-z/R)
          +(2/3)R H'(beta)lambda (1-z/R)^(3/2)+O((1-z/R)^2).

Using Gamma(-3/2)=4sqrt(pi)/3 and c R H'=1 gives (4).

## 4. Unique crossing: exact full-word repair and (5)

Use the previously independently accepted one-crossing event repair of Critic/A13. With only one constrained opening f_y (all other endpoints free), the outermost smaller span a crossing that opening and the exceptional span y share least strict container p>y>a. All other spans form ordinary laminar subtrees; the unique crossing branch consists of ordinary a followed by the remaining ordinary children of y. There are exactly two incoming p markers: one in a strictly before f_y and one strictly after a closes within y. This order, and the absence of other crossing endpoints, are necessary and sufficient by the accepted repair. Reversal exchanges the one-opening and one-closing classes without fixed points.

We extend the repair to exact regular inflation. If the a subtree has size s, delete the p marker and opening y from it. Its Q=c s+3 equal gaps determine the eligible slots. The two inserted tokens must occupy distinct such gaps in increasing order: both are isolated constrained singletons in the saturated skeleton. Conversely any such pair works by the repair, also when the gaps are adjacent within a run. Thus its decorated series is D=(c theta+2)A/2, since binom(Q,2)=Q(Q-1)/2.

After a closes, let y have d ordinary child subtrees of total size t. Insert its one marker into each child. Its opening was already used, so its remaining m-1-d free copies must occupy d+1 positive boundary blocks (before, between, after those children). The root block weights are binom(m-d-2,d), precisely J=H_(m-1). The tail before insertion of the second p marker has full length m(t+1)-1 and primitive length 4t+1: its d children have lengths 4t_i-3 and each y marker adds two primitive positions; the free y blocks add d+1. Hence its available slot count is

    Q_tail=c t+m-2.

All those slots lie strictly after a and within y. Every insertion of the second p marker is eligible and splits one free run. No smaller span can see both p markers, because all lower spans are confined either to a or to the tail. The first p marker and anomalous y opening split two a runs, and the tail marker splits one more. The decorated crossing branch of size b=s+t+1 therefore has exactly 3b-1 free positions. This gives W'=D(c theta+m-2)J(A) after removing maximum y.

At p itself, let q ordinary child components accompany the special crossing component. There are q+2 markers (two for the crossing, one for each ordinary), and p's free tokens can occupy only q+2 boundary blocks. Both here and in the tail the positive-block requirement follows from sharp saturation: if any boundary block is empty, the upper count 3k-2 loses at least one free position (the marker splits cannot compensate). Thus the root compositions number binom(m-q-3,q+1). The special branch can be in q+1 positions, giving coefficient J'(A) W. If instead the unique anomaly is deeper inside an ordinary child, that child is itself saturated with e=1 and Q=c s+2, and the root's ordinary weights give H'(A)(c theta+2)V. These disjoint decompositions recover all words uniquely (the unique constrained opening specifies the special branch). They prove (5), including necessity of all multiplicity restrictions. Equation (6) follows by dividing the last ODE by A' in (2) and applying an integrating factor.

For m=4, A=(exp(6z)-1)/2, W'=(exp(12z)-1)/2 and V'=4V+W. Solving with zero initial conditions gives V=exp(12z)/192-3 exp(4z)/64+z/8+1/24, recovering A51 exactly.

## 5. One-endpoint asymptotic

For m>=5 put delta=1-z/R. From Section 3, A'=lambda/(2R sqrt(delta))+O(1). Since D=A+(c/2)z A',

    W' ~ c^2 J'(beta) lambda^2/(8 delta),
    W = w log(1/delta)+O(1),  w=R c^2 J'(beta)lambda^2/8.

The latter follows by integrating the Puiseux expansion; all remaining terms are integrable at R. Formula (6) shows V is finite at beta, since the logarithmic divergence of W is integrable. The denominator 1-c z H'(A) is asymptotic to c R H''(beta)lambda sqrt(delta). Consequently

    2 V' = [c J'(beta)^2 lambda/(4 H''(beta))]
             delta^(-1/2) log(1/delta)+O(delta^(-1/2)).

A and its derivative extend in the Delta-domain established above, and W,V do so by integration and the linear ODE; their local expansions are convergent Puiseux/log expansions (the O terms can be transferred coefficientwise). Meanwhile B'=H(beta)-H'(beta)lambda sqrt(delta)+O(delta). Standard transfer for delta^(-1/2)log(1/delta) gives R^(-n)n^(-1/2)(log n+O(1))/sqrt(pi); for -sqrt(delta) it gives R^(-n)n^(-3/2)/(2sqrt(pi)). Divide with n=k-1 to obtain (7), with the stated O_m(k) error. For m=5 numerically beta=3.26141868..., R=0.1050107191..., gamma_5=R (since J'=2,H''=2,c=1,H'=1/R). These are illustrative approximations only; the definitions and proof are exact.

## 6. Heterogeneous stable polynomial and weighted Cayley trees

In (1) replace each binomial by its signed polynomial extension. Since a subtree root of rank b has d<=b-1, all upper binomial arguments are nonnegative when m_b>=b (and m_b>=4). Hence the resulting polynomial P_S equals B(S) throughout this region. Its total degree is 2k-2: a parent degree-d factor has degree d, and each of its d child slot factors has degree one, so each tree term has total 2 sum d=2k-2. In the top homogeneous form, the root factor is m_b^d/d!, while a child slot factor is sum_(a in S_i)m_a. Ordering the d distinct child blocks cancels d!. The highest form is exactly the weighted complete-graph spanning-tree polynomial:

    [P_S]_(2k-2) = (prod_(a in S)m_a) (sum_(a in S)m_a)^(k-2).   (8)

To see the bijection, take any labeled tree on S, delete its maximum b, and record its unordered components. The edge from b to each component chooses exactly one endpoint a in that component, of weight m_b m_a. Recursively delete the maximum of each component. This gives precisely the decreasing hierarchy and child-choice factor above, and reconstructs the original tree uniquely. The final product in (8) follows from the classical Prüfer-code tree formula (each label contributes one baseline degree and one factor for each appearance in the code). For k=1 interpret the expression as 1.

On the regular diagonal the degree-2k-2 coefficient is k^(k-2). Stability m>=k is sharp at the immediately preceding integer for k>=5: at m=k-1 only the root degree d=k-1 term has a negative upper binomial argument, -1. It is the all-singleton child partition. All other root and child polynomials are in their valid region. The difference between signed continuation and actual count is exactly

    P_k(k-1)-U_(k-1)(k;0)=(-1)^(k-1)(k-1)!(k-2)^(k-1).

Similarly the individual-coordinate threshold m_b>=b is sharp for b>=5 if all other multiplicities are sufficiently large: at m_b=b-1 every bad term has degree b-1 at b, hence the same nonzero sign, and such a hierarchy exists. No assertion about accidental equality at still smaller m.

## 7. Exact all-order zero-endpoint diagonal coefficients

Let P_k(m) be the stable diagonal polynomial in Section 6, and define P_j(x)=sum_(k>=1) [m^(2k-2-j)]P_k(m) x^k/k!, with nonexistent powers zero. Write T=T(x), T=x exp(T), T(0)=0. Then all P_j are rational in T, with no possible finite pole except T=1. In particular

    P_0=T-T^2/2,
    P_1=-3T^2/2-T^3,
    P_2=T^2(25T^3+183T^2+200T+24)/(24(1-T)),
    P_3=T^3(-9T^5-134T^4-434T^3+168T^2+683T+158)/(12(T-1)^3).

Thus for k>=2 the exact next coefficient is -6(k-1)^2 k^(k-3). For every fixed j>=2, the pole of P_j at 1 has exact order 2j-3, with leading term

    (12^j/3) binom(3/2,j) (1-T)^(3-2j).                    (9)

Consequently the jth diagonal coefficient divided by k^(k-2) is asymptotic to (-6)^j k^j/j! as k grows.

Proof: put eps=1/m and scale x=m^2 z, s=m A, P=m^2 B. Define the coefficientwise polynomial interpolation

    h_eps(s)=sum_(d>=0) s^d/d! prod_(i=d+1)^(2d)(1-i eps).

Each eps^j coefficient is exp(s) times a polynomial: Newton identities express the elementary symmetric polynomial in d+1,...,2d in polynomial power sums, and exponential summation of a polynomial in d gives exp(s) times a polynomial (use falling factorials). This family is analytic jointly near eps=0 for s in any fixed bounded disk: the dth term has absolute bound [|s|(e/d+2e|eps|)]^d. For reciprocal integer m, all terms from floor((m-1)/2)+1 to m-1 vanish and the tail d>=m is O((C/m)^m) on fixed disks, so it has the same jets as actual H_m(s/m); coefficientwise in x it exactly gives the stable polynomials.

The scaled inverse (3) is

    x= exp(-s) X(s,eps)
      = h_eps(s)^(-(1-4eps)/(1-eps))/(1-eps)
        * integral_0^s h_eps(u)^(-3eps/(1-eps)) du.

Here X(s,0)=s and every coefficient X_j(s) is polynomial, by expanding powers via log h_eps=s+polynomial jets and integrating polynomial coefficients. Formal inversion s=T+sum_(j>=1) eps^j S_j(T) gives rational S_j with possible poles only at 1: the linear coefficient of S_j is (1-T) exp(-T), and all lower coefficients are polynomial/rational. Inductively the pole order of S_j is at most 2j-1 (a product of n>=2 earlier S_i with total index j has order <=2j-n, then divide by 1-T). The normalized root P=[s-(1-4eps)x h_eps(s)]/(3eps) has a numerator vanishing at eps=0, so its jets are rational in T. Also dP/dT=(1-T) exp(-T) h_eps(s), showing P_j' has pole order <=2j-2. Rationality therefore gives P_j pole order <=2j-3 for j>=2. The displayed first jets follow from h_1(s)=-3s^2/2-2s, h_2=9s^4/8+19s^3/3+6s^2, h_3=-9s^6/16-29s^5/4-293s^4/12-20s^3 (these denote coefficients after factoring exp(s)); alternatively expand P_x=h_eps(s), s=(1-4eps)xP_x+3eps P, and solve P_j'(T) recursively. Lagrange inversion of P_1 gives the exact next coefficient.

For the sharp pole, the analytic inverse family has a simple critical point near s=1 and critical value Rtilde(eps), both analytic by the implicit function theorem. At eps=0, Rtilde=e^(-1); the first polynomial X_1=s+7s^2/2+3s^3/2 gives Rtilde(eps)=e^(-1)(1+6eps+O(eps^2)). (Indeed s_crit=1+13eps/2+O(eps^2), and X_2= s+2s^2+s^3+23s^4/12+9s^5/8 gives radius second coefficient 169/6.) The analytic family P has a Puiseux expansion at this moving critical value, beginning with an analytic part plus D(eps)(1-x/Rtilde(eps))^(3/2), D(0)=2sqrt(2)/3. This follows by the simple square-root inverse and integration of P_x=h_eps(s); all coefficients are analytic in eps locally. At fixed j>=2, the most singular jet comes only by taking j first-order critical-value shifts from that 3/2 term: D(0) binom(3/2,j) 6^j (1-x/e^(-1))^(3/2-j). Every higher Puiseux power or lower number of shifts is less singular. Since 1-e x~(1-T)^2/2, this is (9). The coefficient is nonzero. Transfer at the tree-function singularity and Gamma recurrence give the claimed ratio (equivalently the jth coefficient of exp(-6eps k)). These are coefficientwise fixed-j asymptotics, not a simultaneous limit in j,k,m. The actual m-scaled radius satisfies m^2 R_m=e^(-1)(1+6/m+169/(6m^2)+O(m^-3)) by the uniform small tail and the same simple critical point; in particular gamma_m->1/2 using scaled derivatives of H,J at s_crit.

## 8. Exact one-endpoint leading diagonal

Since e=1 forces every rank to have a free endpoint, its fixed-k regular inflation is polynomial of degree 2k-2 for m>=k (all upper composition-binomial arguments are nonnegative: a rank has at most k-1 constrained positions). Let d_(k,1) be its highest coefficient. Scaling (5) with x=m^2 z, T=x exp(T), ordinary leading P_0=T-T^2/2, and defining Wtilde=m W and Vtilde=m^2 V, the limits exist coefficientwise by the recurrences. In the limit m A->T, H,J->exp(T), H'/m,J'/m->exp(T). Thus

    Wtilde_x=(theta T)(theta+1)exp(T)/2,
    Vtilde_x=exp(T)(theta Vtilde+Wtilde).

Because theta T=T/(1-T), this gives Wtilde_T=T/[2(1-T)] and Vtilde_T=Wtilde. Integrating from zero,

    sum_(k>=1) d_(k,1) x^k/k!
       = 2Vtilde = (1-T) log(1-T)+T-T^2/2
       = sum_(j>=3) T^j/[j(j-1)].

Lagrange inversion yields the explicit positive formula

    d_(k,1)=sum_(j=3)^k (k-1)! k^(k-j)/[(j-1)(k-j)!].

Its ratio to d_(k,0)=k^(k-2) is asymptotic to (1/2)k log k, by the square-root/log derivative transfer (or the scaled limit of the constants, though interchanging limits is not needed). The ordinary diagonal coefficients are therefore related exactly to weighted Cayley trees; the one-crossing leading face has a separate explicit tree-function formula.

## 9. Reproduction and scope

[Exact Python](../sims/regular_strata_agent107.py), standard library plus SymPy for the polynomial section, enumerates all labeled ordered-triple diagrams through k=5, tests literal endpoint/marker avoidance and latest-right witness assignment, reconstructs the saturated skeleton and weights its actual positive inflations. It matches 255 zero-endpoint homogeneous/heterogeneous tests and 55 one-endpoint tests; m=4 formula through k=35; multivariate highest form through k=5, diagonal polynomials through k=7, first four jets and one-endpoint leading terms by exact rational arithmetic. [Lean scalar checks](../sims/RegularStrata107.lean) kernel PASS eight standard-only declarations on root/tail capacities and stable binomial bounds. These are supplementary, not an end-to-end formalization of the analytic proofs.

The exact regular zero/one strata and all fixed-order zero-endpoint diagonal jets are new author-level companions. They do not determine U_m(k;e) for arbitrary e or the open O(k)-accuracy of total saturated regular-five growth. No new original-problem count; distinct independent mathematical reviews and wider priority remain pending.
