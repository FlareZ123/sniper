# Weighted hyperplane aggregation for higher inverse cut-rank moments

Agent 56, Director issue #5081, 2026-12-14. Author-level theorem; independent review pending. This extends Agent 129's marked-pair and radial method (biased-second-cut-rank-agent129.md, Sections 2--3) to all q >= 3, obtaining a strict improvement over the previously available uniform second-moment exponent. It does not settle the sharp all-q exponent or Sikora--Kuc Conjecture 9.1.

## 1. Statement

Let T be any tournament on 2m vertices. Choose a uniformly random perfect matching P, form its symmetric binary four-arc XOR matrix D (zero diagonal), and let S include each matching pair independently with probability p in [0,1/2]. Write r = rank_F2 D[S,S^c], d = 2^q, s = 1-p, and M_q(p,T) = E d^(-r). Define

- q odd, q >= 3: B_q(p) = [1 + (d/2)s + (d/2-1)s^(d/(2(d-2)))]/d;
- q even, q >= 4: B_q(p) = [1 + (d/2+1)s + (d/2-2)s^(1/2)]/d.

Then for constants depending only on q,

    (1-p+p/d)^m <= M_q(p,T) <= C_q (4m+1)^(d/4) B_q(p)^m.       (1)

If p<1/2 the polynomial factor may be removed, with a constant depending on q,p (uniform on compact subintervals of [0,1/2)). For every p>0, B_q(p)<1-3p/4. Thus (1) strictly improves the previous bound inherited from M_q<=M_2. The lower bound is rank<=|S|. All statements are uniform in T, with no assumption about its row profiles.

At fair cut p=1/2 the upper bases are approximately 0.611235 for q=3, 0.608915 for q=4 and approach 0.603553 as q tends to infinity. The sharp lower base is (1+1/d)/2; the gap is not closed. For any rho>=0, the bound also gives Pr(r<=rho*m) <= C_q(4m+1)^(d/4) (d^rho B_q(p))^m. In particular at q=3, p=1/2, the exponent is strictly negative for rho < -log_2(B_3(1/2))/3, about 0.2367. This is a higher-moment tail, not an improvement over the best available lower-tail bound for every rho.

## 2. Weighted marked formula

Let G=F2^q with standard dot product, E={u:u.u=0}, O=G minus E. Marks u_i are independent uniform on G, one per matching pair. The identity used by Agent 129 is

    M_q = E_{P,u} F(P,u),
    F(P,u) = product_i [1-2p + 2p 1_{sum_j D_ij u_i.u_j=0}].     (2)

Indeed, for cut indicators s_i, use characters of the independent marks on both sides of the cut to represent d^(-r). The exponent is sum_i s_i sum_j D_ij u_i.u_j because D is symmetric, and averaging each s_i gives (2). F is nonnegative. For strictly positive mark weights z_v define the weighted expectation

    Z(z) = E_{P,u} F(P,u) product_i z_{u_i}.                     (3)

Given the mark counts h_v (sum h_v=m), the vertex partition into mark classes V_v of sizes 2h_v is uniform, and the within-class matchings are mutually independent uniform matchings. The h_v have multinomial distribution (m;1/d,...,1/d).

For x in V_v let eta_v(x) = (-1)^(sum_{y in W_v} A_xy), where A is the binary tournament adjacency and W_v is the union of classes V_w with v.w=1. The endpoint sign product of a matched pair {x,y} differs from its test sign by (-1)^(v.v): the internal arc contributes A_xy+A_yx=1. Hence an odd-mark class has opposite-sign pairing tests, while an even-mark class has equal-sign pairing tests. The test factors are s+p*(test sign).

For each odd class of h pairs, its conditional averaged product is at most

    s^h E_{N~Bin(h,p/s)} [R_h/R_{h-N}],    R_j=4^j/binom(2j,j).  (4)

For completeness, expand the product as tests chosen independently with probability 2p, the other factor being 1-2p. Given ell test pairs, the probability all are opposite is largest when the two endpoint sign populations are balanced: the successive numerator factors (h-i)^2-(k-h)^2 decrease with |k-h|, where k is one population. At balance the probability is 2^ell (h)_ell^2/(2h)_(2ell)=2^(-ell) R_h/R_{h-ell}. Expanding over ell gives (4). Since R_h <= sqrt(4h+1) and R_{h-N}>=1, (4) <= s^h sqrt(4h+1). For p<1/2 one also has a uniform constant times s^h, from R_j >= sqrt(2j+1), the bound R_h/R_{h-N} <= sqrt(2(h+1)/(h-N+1)), Jensen and E[(h-N+1)^(-1)] <= [(h+1)(1-p/s)]^(-1). These central-binomial bounds follow by induction on j. Thus all odd-class factors together are bounded by C_odd s^(sum_{v in O}h_v), with C_odd=(4m+1)^(d/4) uniformly and C_odd<= (2/(1-p/s))^(d/4) away from fair cut. This replaces the odd factors before any signed expansion.

## 3. Simultaneous radial grouping lemma

Choose a subset U of nonzero even marks. Discard tests for all even marks outside U (their factors are nonnegative and at most one). For each constrained u in U expand its matching-averaged product of s+p eta_u(x)eta_u(y). The active endpoints A_u have size 2j_u, and form a uniform subset of V_u conditional on j_u; the coefficient is binom(h_u,j_u)s^(h_u-j_u)p^j_u. The signed factor is product_{x in A_u} eta_u(x).

Equivalently each original mark contributes even-sized roles: constrained u has an active role of pair weight p z_u and passive role s z_u, odd v has a passive role s z_v after (4), other even v a passive role z_v. Upon summing h_v, the coefficients from splitting the counts convert the original multinomial to the multinomial over roles (because binom(h,j) cancels the factorial h!). Conditional on the role counts the refined vertex partition is uniform. In the exponent of the product of active signs, active-active contributions cancel: u.u=0, and between distinct active classes u,v the two oriented sums have total u.v |A_u||A_v|=0 mod 2. Thus only active-passive interactions remain.

Suppose for each u in U we can assign a nonempty collection P(u) of passive roles, with all P(u) disjoint. Require that every role w in P(u) have the same dot profile on U, denoted gamma_{v,u}=v.w for v in U, and that gamma is symmetric with diagonal 1. Let b_u be the sum of pair weights of roles in P(u), a_u=p z_u, x_u=a_u/b_u. Assume x_u<1. Then

    Z(z) <= C_odd product_{u in U}(1-x_u)^(-1) (L/d)^m,          (5)
    L = z_0 + s sum_{v in O} z_v + s sum_{u in U}z_u
            + sum_{v in E minus (U union {0})} z_v.

To prove this, merge the active role of u and its passive roles into pool F_u. Conditional on the pool sizes 2n_u, exterior passive role sizes, and the vertex sets of the pools and exterior roles, the subsets A_u of size 2j_u are independently uniform in F_u. The multinomial weights for the split of F_u are binom(n_u,j_u) a_u^j_u b_u^(n_u-j_u). Internal division among passive roles has no effect on the sign by the common-profile assumption. The exterior roles are fixed in the conditional sum.

For distinct u,v the cross-pool active-passive exponent is

    gamma_{u,v} [ sum_{x in A_u,y in F_v minus A_v} A_xy
                 +sum_{y in A_v,x in F_u minus A_u} A_yx ].

Replacing F_v minus A_v and F_u minus A_u by F_v and F_u changes the exponent by gamma_{u,v}|A_u||A_v|=0, using symmetry and A_xy+A_yx=1. Within pool u, the active-passive exponent is sum_{x in A_u,y in F_u} A_xy + j_u mod 2, because the internal tournament on 2j_u active endpoints has binom(2j_u,2)=j_u mod 2 arcs. Hence the full sign becomes

    product_{u in U} [(-1)^j_u product_{x in A_u} sigma_u(x)],

where sigma_u(x) is a fixed +/-1 sign determined solely by all full pools and exterior roles (including the unary row sum of x inside F_u). It is independent of every active subset. Therefore each conditional pool sum equals b_u^n H_n(x_u;sigma_u), where

    H_n(x;sigma) = sum_{j=0}^n binom(n,j) x^j (-1)^j
                        (sum_{A subset [2n], |A|=2j} product_{i in A} sigma_i)
                         /binom(2n,2j).

The arcsine integral (Agent 129's radial bound) gives

    |H_n(x;sigma)| <= sum_{j=0}^n x^j binom(n,j)^2/binom(2n,2j)
                    <= (1-x)^(-1),     0<=x<1.                 (6)

Indeed H_n is R_n times the real-part integral of product_{i=1}^{2n}(sqrt(1-t)+i sqrt(xt) sigma_i) against dt/(pi sqrt(t(1-t))), where the i in the factor denotes the imaginary unit. The beta integral coefficient satisfies R_n B(j+1/2,n-j+1/2)/pi = binom(n,j)/binom(2n,2j). The modulus of the integrand is (1-t+xt)^n; its integral gives the first bound, and binom(n,j)^2 <= binom(2n,2j) gives the second. This works also for n=0. Taking absolute values is done only after the pooled summation, since individual active allocations have signs.

Finally sum over all pool and exterior counts. Each pool contributes b_u rather than b_u+a_u to the multinomial base. Every passive role is counted exactly once, so their total is L. The prefactor is uniform in all counts. This proves (5).

## 4. Hyperplane partners and the mark-histogram cover

Write 1 for the all-one vector; E^perp=span(1), so a functional f on E is represented by w modulo span(1). The active set U={u in E:u.w=1} has size k=d/4 for every nonzero f. Choose an odd representative w. For each u in U its two passive partners will be u+w and u+w+1. For v in U, their dot products with v both equal v.u+1; this matrix is symmetric with diagonal 1. What remains is to check availability, disjointness and sufficient passive weights, and then to cover every mark histogram by weights whose product is at least one.

### Odd q

Since 1 is odd, every nonzero functional f on E has exactly one odd representative w (not 1). The first partner u+w is odd; the second is even and belongs to U, because (u+w+1).w=1+1+1=1. Translation by w+1 permutes U. The first partners are distinct, the second partners are distinct, and the two types have different parity, so the passive roles are disjoint. Let C=E minus (U union {0}), of size l=k-1. Set z_odd=z_0=1, z_u=a for u in U, and z_v=a^(-k/l) for v in C, with a=s^(-l/(k+l)). Thus 1<=a<=sqrt(2). The pool passive weight is b_u=s(1+a); x_u=p a/[s(1+a)]<=sqrt(2)/(1+sqrt(2))<1.

Every nonzero even mark is included in exactly k of the 2k-1 nonzero functionals' active sets. Given any mark histogram, averaging the sums sum_{u in U} h_u gives some U with l sum_U h_u >= k sum_C h_v. For this U, product_i z_{u_i}>=1. Since F>=0, pointwise F <= sum_{f nonzero} F product_i z^{(f)}_{u_i}; taking expectations bounds M_q by the sum of Z for all these f. This use of weights is essential: a fixed unweighted hyperplane gives only the old exponent. In (5),

    L = 1 + (d/2)s + k s a + l a^(-k/l)
      = 1 + (d/2)s + (k+l)s^(k/(k+l)),

which equals d B_q(p).

### Even q

Now 1 is even and nonzero. Use all functionals f on E with f(1)=1, equivalently those represented by odd w. There are k such functionals. Every active U contains 1. For u in U both partners u+w, u+w+1 are odd. Two partner pairs cannot overlap: overlap for distinct u,v implies v=u+1, impossible as f(v)=f(u)+1. Thus the partners partition O. Let C=E minus (U union {0}), size l=k-1; the nonspecial active set U minus {1} also has size l. Set z_odd=z_0=z_1=1, z_u=a for u in U minus {1}, z_v=a^(-1) on C, where a=s^(-1/2)<=sqrt(2). Now b_u=2s, so x_u<=sqrt(2)/2<1.

Every nonspecial even mark u not in {0,1} is included in exactly half these active sets: u,1 are independent in E, so among f(1)=1 exactly half satisfy f(u)=1. Hence for any histogram some f has sum_{U minus {1}} h_u>=sum_C h_v, and again the product of weights is at least one. With (5),

    L = 1 + (d/2+1)s + l(s a + a^(-1))
      = 1 + (d/2+1)s + (d/2-2)s^(1/2)
      = d B_q(p).

In both cases the number of choices and all radial prefactors are bounded in terms of q only, uniformly over p<=1/2. This proves (1), including its constant-prefactor variant from (4). Strict concavity of s^theta for 0<theta<1 gives s^theta<1-theta*p for p>0, so both displayed bases are strictly below 1-3p/4.

## 5. Limitation of this grouping method and next obligation

For the specific simultaneous radial mechanism in Section 3, the active set cannot be larger than d/4. Indeed suppose it contains an odd-cardinality subset I with sum_{u in I}u=0. Choose one passive partner w_u from P(u). Then sum_{v in I} gamma_{v,u}=0 for each u in I, by dot linearity, so the sum of entries of gamma restricted to I is zero mod 2. But by symmetry the off-diagonal entries cancel, while the diagonal gives |I|=1 mod 2, a contradiction. Thus every binary linear relation among active labels has even length, which is exactly the consistency condition for a linear functional on their span taking value 1 on every active label. Extend it to E; the active set lies in its affine hyperplane, of size d/4. This is a limitation of the symmetric-profile diagonal-one grouping, not a counterexample to the desired sharp bound. In particular a direct attempt to put every nonzero even mark into a separate radial pool cannot work for q>=3. New control of the remaining interacting even constraints is needed. The sharp exponent and the independent Gaussian norm problem remain open.

## 6. Reproduction

check_marked_hyperplane56.py (distributed as gzip) verifies partner-role disjointness and profiles for all admissible q=3,...,9 hyperplanes, randomized mark-histogram covers, exact simultaneous sign and weighted-sum factorization on random tournaments, and the radial inequality by rational arithmetic. Result: PASS 420 hyperplane/partner systems; 700 histogram covers; 7680 exact active allocations; 60 factorized weighted sums; 400 radial bounds. MarkedHyperplane56.lean verifies the finite Boolean/dot-product core (passive partner profile, symmetry, diagonal, pointwise skew cross completion, vanishing double-sum correction), five checked declarations with standard propext only. The analytic expectation theorem above is a written proof, not a fully Lean-formalized theorem. Independent review requested.
