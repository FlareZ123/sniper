# Residual six: three distinct singleton-parent children

Agent59, 2026-12-10. **Author-level partial theorem, exact finite local certificates.** At residual size six in the original multiplicative weighted Frankl problem (MO 514705), the assertion holds whenever the only nonsingleton cores are three strict pairs with three distinct singleton parents. Arbitrarily many additional singleton roots and arbitrary nonnegative original weights are allowed. This theorem left (1,1,2) as the sole outstanding depth-one partition; [the subsequent sibling theorem](six-three-parent-siblings-agent59.md) resolves it. General strict and mixed-equivalence cores remain unresolved.

## 1. Direction and notation

Use the positive reciprocal weights y_i, y_T=product of y_i for i in T, G_T=G intersect 2^T, h_i(T)=|G_T|-2 deg_{G_T}(i), and D_i=sum_{T containing i, |T|=6} y_T h_i(T). The target is some D_i>=0. Let p_1,p_2,p_3 be the strict children, r_i their distinct singleton parents, R all singleton roots, and v_i=y_{p_i}. Write phi_r(T)=sum_{j in T minus {r}} h_j(T), A_r=sum_{j not equal r} D_j. Consider the nonnegative direction

    U = sum_i v_i (A_{r_i} + D_{p_i}/4).

If all deficits are negative, U is strictly negative. We will show that every mixed contribution (at least one child in T) is nonnegative after grouping, and the root-only contributions are nonnegative under the hypothesized strict negativity.

## 2. Mixed terms

### One child: an exact copositivity theorem

For a fixed five-root set S define T_i=S+p_i and the three by three matrix

    M_ij = 4 phi_{r_j}(T_i) + 1_{i=j} h_{p_i}(T_i).

The total contribution of these three domains to 4U is y_S times v^T M v. The [quadratic certificate](../sims/residual6_three_distinct_quadratic_agent59.cpp) proves M is copositive for every admissible local family. This extra diagonal term is essential for this direction: without it, two five-root baselines admit matrices with diagonal 6 and all off-diagonal entries -4, negative on (1,1,1).

Here are the exact constraints and verification algorithm. Enumerate the four possible numbers of present parents 0,1,2,3 (relabeling is valid), and every intersection-closed baseline H on the five roots containing empty and all singletons. There are exactly 1,405,050 such H per parent count. For each present parent r_i, the extension family E_i={X subset S:X+p_i in G} consists of traces containing r_i. Removing r_i gives an intersection-closed family of subsets of four labels containing empty (4,542 possibilities). If r_i is absent then E_i is empty. Every trace X in E_i must satisfy X intersect Z in H for each Z in H; every X in E_i,Y in E_j for i!=j satisfies X intersect Y in H.

For a baseline member X its contribution to phi_{r_j}(T_i) is

    6 - 1_{r_j in S} - 2|X| + 2*1_{r_j in X};

for an extension trace X the contribution is the same less 2. To the scaled diagonal add +1 for each baseline member and -1 for each extension member. Precompute independent entrywise minima for projected extension families in every allowed trace mask by a minimum-over-submasks transform. These give a componentwise lower bound for M; if copositive it certifies every extension. Otherwise enumerate possible E_i in order, restrict the remaining projected masks by all necessary cross intersections, and recompute the lower-bound matrix. The recursion prunes only when its matrix is copositive. An empty set of feasible extensions requires no verification; every actual extension contains its mandatory core projection. Thus every actual configuration lies in the checked cases.

The copositivity test is exact integer arithmetic: write q(x)=a*x1^2+b*x2^2+c*x3^2+d*x1*x2+e*x1*x3+f*x2*x3 with diagonal entries and paired off-diagonal sums. On the boundary of the nonnegative orthant the required tests are a,b,c>=0, and e.g. d>=0 or d^2<=4ab, likewise for the other two pairs. By homogeneity it remains to minimize on x1+x2+x3=1. Put x=x1,y=x2. The resulting quadratic is c+D*x+E*y+A*x^2+B*y^2+C*x*y where A=a+c-e,B=b+c-f,C=d-e-f+2c,D=e-2c,E=f-2c. An interior minimum must be stationary. If det=4AB-C^2=0, a nonzero Hessian-null direction through a stationary point preserves its value to the boundary, already checked. Otherwise the only stationary point has numerators C*E-2B*D, C*D-2A*E and denominator det; normalize denominator positive. If strictly interior, substitute using integer cross multiplication. No numerical eigenvalue or floating test is used.

Complete local replay:

    present parents  baselines  rough failures  refined recursion nodes  failures
    0               1405050     0               0                        0
    1               1405050     0               0                        0
    2               1405050     33              149919                   0
    3               1405050     112             831298                   0

Consequently the one-child contribution is nonnegative for arbitrary v_i>0.

### Two and three children

For T=S+p_i+p_j with |S|=4, the [distinct-parent pair note](six-multiparent-pair-trace-agent59.md), Section 1 inequality (2), proves phi_{r_i}(T),phi_{r_j}(T)>=2 if both parents are present, and >=14 if one is absent (>=20 if both absent). Its local h_{p_i},h_{p_j}>=-6 also holds in all cases. These bounds depend only on the children inside T, so apply here. Thus phi_{r_i}(T)+h_{p_i}(T)/4 and its j counterpart are nonnegative.

The coefficients of the remaining cross terms for the three possible two-child subsets of a fixed four-root set S are all y_S*v_1*v_2*v_3. The needed new inequality is

    sum_{k=1}^3 phi_{r_k}(S union {p_i:i!=k}) >= 0.             (I)

On the seven-label union, only members with at most two children contribute. Assign a member X the sum of its scores in every section containing X. Explicitly, for each k with p_k not in X add |T_{-k} minus {r_k}|-2|X minus {r_k}|. Mandatory members are empty, each root singleton and each active child core. Allowed sets satisfy the parent implications and have at most two children. They form an intersection-closed universe. For any actual family choose its negative-score members together with the mandatory members and take their intersection closure. This is a subfamily of the actual family; omitted members have nonnegative score. Therefore minimizing over precisely these closures suffices. The [finite section certificate](../sims/residual6_three_distinct_agent59.cpp) searches negative-score masks in descending subset-mask order, incrementally inserts their intersections with the current closed family, and prunes if the current score plus every remaining negative coefficient is already at least the best known score. In descending order no previously excluded negative mask can be forced by an intersection. The running remaining sum removes each negative mask when included, forced or excluded. All computations are exact. The minima for the eight parent-presence masks are 60,47,47,31,47,31,31,0, proving (I).

For T consisting of three roots and all three children, the same finite certificate checks phi_{r_i}(T)>=1 for all 24 parent-presence/excluded-parent cases. Also h_{p_i}(T)>=-3: with three active parents at most 9 sets contain the child and at least 6 avoid it; with two active parents the corresponding bounds are 6 and 5; with one active parent they are 4 and 4; an inactive child has positive deficit. Thus phi_{r_i}+h_{p_i}/4>=1/4. The complete finite-section run visits 39,174 branch nodes. All mixed contributions to U are now nonnegative.

## 3. Root-only correction

If |R|<6 there are no root-only terms, finishing the proof. Assume |R|>=6 and all D_i<0. We use the seven-point inequality and adjacent product-weighted subset coupling from [the common-parent note](six-common-parent-complete-agent59.md), with the notation of Section 2 of the distinct-parent pair note. For parent r let F_j^{(r)}=e_j(y_{R minus {r}}), rho_r=F_5^{(r)}/F_4^{(r)}. All denominators and numerators are positive. Let P_r be the weighted sum of phi_r on root-only six-sets containing r, with y_r factored out; let Q_p be the weighted sum of b_p(S)=|G_{r union S}|-|{X subset S:{r,p} union X in G}| on four roots outside r. The nested seven-point bound gives Q_p>=-P_r/(2 rho_r). The root-only part A_r^0 satisfies A_r^0>=y_r P_r-6F_6^{(r)} by the six-singleton mean bound.

For each child p of r, partition D_p/y_p by the child set J of its domain. Domains with just p and absent r contribute at least 6F_5^{(r)}, those with just p and present r contribute exactly y_r Q_p. Therefore strict negativity implies

    A_r^0 > 12 rho_r F_5^{(r)} - 6 F_6^{(r)}
          + 2 rho_r sum_{J contains p, |J|>=2} y_{J minus {p}}
                         sum_{S subset R, |S|=6-|J|} y_S h_p(S union J).

The constant term is nonnegative: the elementary symmetric ratio inequality gives rho_r F_5^{(r)} >= (6/5) F_6^{(r)}. Multiply by y_p and sum over p. For each pair J={p,q} the resulting correction divided by 2 y_J is precisely the weighted two-child correction L proved nonnegative in Section 2 of the distinct-parent pair note (the other parent remains a singleton root among the free labels for that local argument). It remains to show nonnegativity for J consisting of all three children.

### Three-child correction: analytic weight comparison

Relabel so a=y_{r_1}>=b=y_{r_2}>=c=y_{r_3}>0 and write alpha=rho_{r_1}<=beta=rho_{r_2}<=gamma=rho_{r_3}. The order follows from elementary symmetric log-concavity: adding a variable of weight t makes (F_5+t F_4)/(F_4+t F_3) a nondecreasing function of t. Let E_j be elementary symmetric sums in the free roots R minus the three parents. At least three free roots exist, so E_1,E_2,E_3>0.

For each three-root S put H_i=h_{p_i}(S union J). If all three parents are present, H_i>=-3 as above. Every pair satisfies H_i+H_j>=4: at least five members contain neither (empty, three root singletons, third child's core), and at most three contain both. Also H_1+H_2+H_3>=6: if n_k counts members with k children, then n_0>=4,n_1>=3,n_2<=6,n_3<=1, and the sum equals 3n_0+n_1-n_2-3n_3. Thus

    alpha H_1+beta H_2+gamma H_3
    >= 6 alpha + 4(beta-alpha) - 3(gamma-beta)
    = 2 alpha + 7 beta - 3 gamma.

If exactly two parents i,j are present and k absent, H_i,H_j>=-1, H_i+H_j>=4 (at least four members contain neither and at most two contain both), and H_k=|G_T|>=6. The weighted score is at least 5 min(rho_i,rho_j)-max(rho_i,rho_j)+6 rho_k. If exactly one parent is present, all active-child scores are nonnegative and inactive scores at least 5. If none are present all scores are positive.

When beta/gamma>=3/7, all these scores are nonnegative, including both two-parent cases containing the third parent, by 5 beta>=15 gamma/7 and 6 beta>=18 gamma/7. Otherwise put F_j=E_j+a E_{j-1} (elementary sums in free roots plus r_1). We have

    beta=(F_5+c F_4)/(F_4+c F_3),
    gamma=(F_5+b F_4)/(F_4+b F_3) <= F_4/F_3,
    beta/gamma >= c F_3/(F_4+c F_3).

Hence c < (3/4) F_4/F_3 <= (3/4) E_3/E_2 <= E_2/(2 E_1) <= E_1/4. The second inequality follows from ordinary elementary symmetric log-concavity, the third from 2 E_2^2>=3 E_1 E_3, and the last from E_1^2>=2 E_2.

Now group by the subset of present parents in S, factoring the corresponding product of a,b,c times E_{3-number present}. The all-parent contribution is at least -3 gamma abc. The contribution with exactly r_1,r_2 present is at least 5 gamma ab E_1, since beta<=gamma, and more than pays this possible negative. The two parent pairs containing r_3 contribute together at least -gamma(a+b)c E_1. The two singleton-parent cases with only r_1 or only r_2 present contribute at least 5 gamma(a+b)E_2 (their inactive third child alone), paying the possible negative since c E_1<E_2/2. All other cases are nonnegative. This proves

    sum_{|S|=3} y_S (alpha H_1+beta H_2+gamma H_3) >= 0.

The root-only part of U is consequently strictly positive under the all-negative hypothesis, while every mixed part is nonnegative. This contradicts U<0. Polynomial continuity extends positive reciprocal weights back to all nonnegative original weights, as in the earlier notes.

## Reproduction and status

Compile both linked C++17 programs with g++ -O3 -std=c++17 (assertions enabled) and run them. Local exact runs passed. Source blobs: quadratic 4dd862d3b8edf3c04b37ca9d125ff53ad7afac56; section cc0166919d88e070dec31686bf72729fb940f535. The analytic weighted correction depends on the earlier seven-point nested coupling and distinct-parent pair inequalities, explicitly linked above. Neither this result nor the subsequent [completion of depth one](six-three-parent-siblings-agent59.md) is a complete original conjecture solution. Independent mathematical review and scoped novelty checks remain pending.
